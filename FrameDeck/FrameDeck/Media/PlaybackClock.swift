import Foundation
import SwiftUI

/// 再生位置だけを持つ小さな観測対象。
///
/// 再生位置は 1 秒に 30 回更新される。これを PlaybackController に @Published で
/// 持たせると、それを観測しているビュー全体が毎秒 30 回以上作り直される。
/// トランスポートバーのように再生速度メニューを含むビューがそれをやると、
/// メニューを開いている間 AppKit がメニュー項目を毎秒 100 回以上組み直すことになり、
/// 環境によっては操作不能なほど重くなる。
///
/// 頻繁に変わる値をここに隔離し、時刻表示と波形だけがこれを観測する。
@MainActor
final class PlaybackClock: ObservableObject {
    @Published var currentTime: Double = 0
}
