import Foundation

public struct DaemonConfig: Codable, Sendable, Equatable {
    public let pid: Int
    public let httpsPort: Int
    public let httpPort: Int
    public let lsVersion: String
    public let csrfToken: String
    public let subclientType: String?

    public init(
        pid: Int,
        httpsPort: Int,
        httpPort: Int,
        lsVersion: String,
        csrfToken: String,
        subclientType: String? = nil
    ) {
        self.pid = pid
        self.httpsPort = httpsPort
        self.httpPort = httpPort
        self.lsVersion = lsVersion
        self.csrfToken = csrfToken
        self.subclientType = subclientType
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pid = try container.decode(Int.self, forKey: .pid)
        self.httpsPort = try container.decodeIfPresent(Int.self, forKey: .httpsPort) ?? 0
        self.httpPort = try container.decodeIfPresent(Int.self, forKey: .httpPort) ?? 0
        self.lsVersion = try container.decodeIfPresent(String.self, forKey: .lsVersion) ?? ""
        self.csrfToken = try container.decode(String.self, forKey: .csrfToken)
        self.subclientType = try container.decodeIfPresent(String.self, forKey: .subclientType)
    }

    /// Returns candidate base URLs to try in order (HTTPS first if enabled, then HTTP).
    public var candidateBaseURLs: [URL] {
        var urls: [URL] = []
        if httpsPort > 0, let httpsURL = URL(string: "https://127.0.0.1:\(httpsPort)") {
            urls.append(httpsURL)
        }
        if httpPort > 0, let httpURL = URL(string: "http://127.0.0.1:\(httpPort)") {
            urls.append(httpURL)
        }
        return urls
    }
}
