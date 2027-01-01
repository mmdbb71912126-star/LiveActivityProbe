//
//  ProbeIntents.swift
//  LiveActivityProbeWidgetExtension
//
//  Live Activity 里可点击的 AppIntent。全部跑在 Widget Extension 进程，
//  所以每一步都要自己写 App Group（跨进程）+ 立刻 update 回 Live Activity。
//

import ActivityKit
import AppIntents
import Foundation

// MARK: - +1

struct FeedIntent: AppIntent {

    static var title: LocalizedStringResource = "探针 +1"
    static var isDiscoverable: Bool = false

    func perform() async throws -> some IntentResult {
        let store = SharedStore.shared
        let next = store.count + 1
        store.commit(event: .intentFeed, detail: "widget +1 → count=\(next)", count: next)
        await LiveActivityRefresher.refreshAll()
        return .result()
    }
}

// MARK: - 点计数区域

struct PetIntent: AppIntent {

    static var title: LocalizedStringResource = "探针计数区点击"
    static var isDiscoverable: Bool = false

    func perform() async throws -> some IntentResult {
        SharedStore.shared.commit(event: .intentPet, detail: "widget 点计数区域")
        await LiveActivityRefresher.refreshAll()
        return .result()
    }
}

// MARK: - 打开 App

struct OpenAppIntent: AppIntent {

    static var title: LocalizedStringResource = "打开 App"
    static var isDiscoverable: Bool = false
    static var openAppWhenRun: Bool = true

    func perform() async throws -> some IntentResult {
        SharedStore.shared.commit(event: .intentOpenApp, detail: "widget 点“打开App”")
        await LiveActivityRefresher.refreshAll()
        // 注意：OpenURLIntent 在扩展里要 iOS 18+，本工程最低 17.0，所以不用它，
        // 靠上面的 openAppWhenRun 直接把 App 拉到前台。
        return .result()
    }
}

// MARK: - 刷新

struct RefreshIntent: AppIntent {

    static var title: LocalizedStringResource = "刷新 Live Activity"
    static var isDiscoverable: Bool = false

    func perform() async throws -> some IntentResult {
        SharedStore.shared.commit(event: .intentRefresh, detail: "widget 点“刷新”")
        await LiveActivityRefresher.refreshAll()
        return .result()
    }
}
