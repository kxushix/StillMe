import Foundation

/// Keeps a folder out of iCloud and device backups.
///
/// Accepts only folders inside the app's Application Support directory,
/// so Dart cannot change the backup state of any other location.
final class BackupExclusionApi: BackupExclusionHostApi {
  func excludeFromBackup(path: String) throws {
    guard
      let supportDirectory = FileManager.default.urls(
        for: .applicationSupportDirectory, in: .userDomainMask
      ).first
    else {
      throw PigeonError(
        code: "no-support-directory",
        message: "Application Support directory not found.",
        details: nil)
    }

    let supportPath = supportDirectory.resolvingSymlinksInPath().path
    var folder = URL(fileURLWithPath: path, isDirectory: true).resolvingSymlinksInPath()
    guard folder.path.hasPrefix(supportPath + "/") else {
      throw PigeonError(
        code: "invalid-path",
        message: "The folder is not inside Application Support.",
        details: nil)
    }

    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    do {
      try folder.setResourceValues(values)
    } catch {
      throw PigeonError(
        code: "set-failed",
        message: "Could not exclude the folder from backups.",
        details: nil)
    }
  }
}
