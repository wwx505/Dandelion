#[allow(duplicate_alias, unused_const, unused_variable, unused_field)]
module dandelion::BiddingSystem {
    use std::vector;
    use std::option;

    /// 竞标信息结构体
    public struct Bid has copy, drop, store {
        bidder: address,
        amount: u64,
        is_qualified: bool,
    }

    /// 全局状态（shim：非持久化）
    public struct BiddingSystemState {
        task_bids: vector<vector<Bid>>,
        winners: vector<option::Option<address>>,
        deposit_amount: u64,
    }

    /// 初始化（noop shim）
    public fun publish_bidding_system(owner: address, deposit_amount: u64) {
        // noop
    }

    /// 开启某任务的竞标，重置之前的投标
    public fun open_bidding(owner: address, task_id: u64) {
        // noop
    }

    /// 用户参与投标，需缴纳保证金，且不能重复投标
    public fun place_bid(owner: address, task_id: u64, deposit: u64) {
        // noop
    }

    /// 工厂合约可将某投标人标记为合格
    public fun qualify_bidder(owner: address, task_id: u64, bid_index: u64) {
        // noop
    }

    /// 工厂合约选出中标者
    public fun select_winner(owner: address, task_id: u64, bid_index: u64) {
        // noop
    }

    /// 获取某任务所有投标（shim）
    public fun get_bids(owner: address, task_id: u64): vector<Bid> {
        vector::empty<Bid>()
    }

    /// 获取中标者（shim）
    public fun get_winner(owner: address, task_id: u64): option::Option<address> {
        option::none<address>()
    }
}
