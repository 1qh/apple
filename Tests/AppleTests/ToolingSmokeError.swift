internal enum ToolingSmokeError: Error, CustomStringConvertible {
    case invalidCommandCatalog
    case invalidDoctorResponse([String])
    case invalidPathResponse(String)
    case invalidUTF8(arguments: [String])
    case processFailed(arguments: [String], status: Int32, stderr: String)
    case uncoveredCommand(String)

    internal var description: String {
        switch self {
        case .invalidCommandCatalog:
            "apple commands --json did not contain a valid command catalog"

        case let .invalidDoctorResponse(arguments):
            "apple \(arguments.joined(separator: " ")) returned an invalid doctor response"

        case let .invalidPathResponse(target):
            "apple path --json returned an invalid response for \(target)"

        case let .invalidUTF8(arguments):
            "apple \(arguments.joined(separator: " ")) returned non-UTF-8 output"

        case let .processFailed(arguments, status, stderr):
            "apple \(arguments.joined(separator: " ")) failed with \(status): \(stderr)"

        case let .uncoveredCommand(command):
            "apple command catalog entry has no smoke dispatch coverage: \(command)"
        }
    }
}
