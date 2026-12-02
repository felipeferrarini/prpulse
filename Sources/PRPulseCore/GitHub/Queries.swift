enum PRFragment {
    case mine, review
}

enum Queries {
    static let viewer = """
    query { viewer { login organizations(first: 100) { nodes { login } } } }
    """

    static let organization = """
    query($login: String!) { organization(login: $login) { login } }
    """

    static let repositories = """
    query($owner: String!, $after: String) {
      repositoryOwner(login: $owner) {
        repositories(first: 100, after: $after, isArchived: false, orderBy: { field: PUSHED_AT, direction: DESC }) {
          pageInfo { hasNextPage endCursor }
          nodes { name }
        }
      }
    }
    """

    static func activity(organizations: [String], viewer: String, since: String) -> String {
        let aliases = organizations.enumerated().map { index, org in
            let search = escaped("org:\(org) is:pr involves:\(viewer) updated:>=\(since)")
            return "o\(index): search(query: \"\(search)\", type: ISSUE, first: 1) { issueCount nodes { ... on PullRequest { updatedAt } } }"
        }
        return "query {\n\(aliases.joined(separator: "\n"))\n}"
    }

    static let reviewThreadsPage = """
    query($id: ID!, $after: String) {
      node(id: $id) {
        ... on PullRequest {
          reviewThreads(first: 100, after: $after) {
            pageInfo { hasNextPage endCursor }
            nodes { isResolved comments(first: 1) { nodes { author { login __typename } } } }
          }
        }
      }
    }
    """

    /// `includesStacks` asks for the stack of every pull request; a host that does not know the field is asked without it.
    static func search(_ fragment: PRFragment, includesStacks: Bool = true) -> String {
        """
        query($q: String!, $first: Int!, $after: String) {
          search(query: $q, type: ISSUE, first: $first, after: $after) {
            issueCount
            pageInfo { hasNextPage endCursor }
            nodes { ... on PullRequest { \(fields(fragment))\(includesStacks ? stackFields : "") } }
          }
        }
        """
    }

    static let nudgeTargets = """
    query($owner: String!, $repo: String!, $number: Int!, $login: String!) {
      repository(owner: $owner, name: $repo) { pullRequest(number: $number) { id } }
      user(login: $login) { id }
    }
    """

    static let requestReviews = """
    mutation($pullRequest: ID!, $users: [ID!]) {
      requestReviews(input: { pullRequestId: $pullRequest, userIds: $users, union: true }) { clientMutationId }
    }
    """

    static let addComment = """
    mutation($subject: ID!, $body: String!) {
      addComment(input: { subjectId: $subject, body: $body }) { clientMutationId }
    }
    """

    private static let stackFields = """

    stack { number size baseRefName }
    stackEntry { position }
    """

    static func checks(for refs: [PullRequestRef]) -> String {
        let aliases = refs.enumerated().map { index, ref in
            """
            pr\(index): repository(owner: "\(escaped(ref.owner))", name: "\(escaped(ref.repo))") {
              pullRequest(number: \(ref.number)) {
                commits(last: 1) { nodes { commit { statusCheckRollup {
                  state
                  contexts(first: 100) { nodes {
                    __typename
                    ... on CheckRun { conclusion status isRequired(pullRequestNumber: \(ref.number)) }
                    ... on StatusContext { state isRequired(pullRequestNumber: \(ref.number)) }
                  } }
                } } } }
              }
            }
            """
        }
        return "query {\n\(aliases.joined(separator: "\n"))\n}"
    }

    private static func escaped(_ value: String) -> String {
        value.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"")
    }

    private static let identity = """
    number title url state isDraft createdAt headRefName
    repository { name owner { login } }
    author { login __typename }
    reviewRequests(first: 20) { nodes { requestedReviewer { ... on User { login } } } }
    """

    private static func fields(_ fragment: PRFragment) -> String {
        switch fragment {
        case .mine:
            identity + """

            id reviewDecision mergeable mergeStateStatus
            reviewThreads(first: 100) {
              pageInfo { hasNextPage endCursor }
              nodes { isResolved comments(first: 1) { nodes { author { login __typename } } } }
            }
            comments(last: 50) { nodes { createdAt body author { login __typename } } }
            reviews(last: 50) { nodes { state body submittedAt author { login __typename } } }
            commits(last: 100) { nodes { commit { authoredDate author { user { login } } } } }
            """
        case .review:
            identity + """

            reviewDecision mergeable mergeStateStatus
            reviews(last: 50) { nodes { state submittedAt author { login __typename } } }
            comments(last: 10) { nodes { createdAt body author { login __typename } } }
            """
        }
    }
}
