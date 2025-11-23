#[allow(duplicate_alias, unused_const, unused_variable, unused_field)]
module dandelion::Escrow {
    use std::vector;

    /// 托管全局状态（shim：非持久化）
    public struct EscrowState {
        task_funds: vector<u64>,
        platform_pool: u64,
    }

    /// 初始化（noop shim）
    public fun publish_escrow(owner: address) {
        // no-op for compilation
    }

    /// 存入资金到特定任务（noop shim）
    public fun deposit_funds(owner: address, task_id: u64, amount: u64) {
        // noop
    }

    /// 释放资金给中标者
    public fun release_funds(owner: address, task_id: u64, winner: address) {
        // noop
    }

    /// 退还资金给任务创建者
    public fun refund_funds(owner: address, task_id: u64, creator: address) {
        // noop
    }

    /// 将恶意任务资金转入平台池
    public fun add_to_pool(owner: address, task_id: u64, amount: u64) {
        // noop
    }

    /// 争议处理中扣除保证金逻辑（预留接口）
    public fun slash_deposit(owner: address, task_id: u64, bidder: address) {
        // noop
    }

    /// 批量奖励仲裁员（如恶意任务仲裁）
    public fun reward_jurors(owner: address, task_id: u64, jurors: vector<address>, total_amount: u64) {
        // noop
    }

    /// 处理投票结果并奖励胜者
    public fun settle_vote_and_reward(owner: address, task_id: u64, winner: address, reward_amount: u64) {
        // noop
    }

    /// 平台提取平台池资金
    public fun withdraw_platform_pool(owner: address, platform_addr: address) {
        // noop
    }

    /// Getter
    public fun get_task_funds(owner: address, task_id: u64): u64 {
        0
    }
    public fun get_platform_pool(owner: address): u64 {
        0
    }
}
