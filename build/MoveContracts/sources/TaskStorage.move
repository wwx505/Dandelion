#[allow(duplicate_alias, unused_const, unused_variable, unused_field)]
module dandelion::TaskStorage {
    use std::vector;
    use std::string;
    use std::option;

    /// 任务状态
    const CREATED: u8 = 0;
    const BIDDING: u8 = 1;
    const IN_PROGRESS: u8 = 2;
    const PENDING_EMPLOYER_CONFIRM: u8 = 3;
    const COMPLETED: u8 = 4;
    const DISPUTED: u8 = 5;
    const PENDING_DISPUTE_PERIOD: u8 = 6;
    const DELETED: u8 = 7;

    /// 参与者存款结构体
    public struct Deposit has copy, drop, store {
        addr: address,
        amount: u64,
    }

    /// 任务结构体
    public struct Task has store {
        id: u64,
        title: string::String,
        ipfs_hash: string::String,
        complete_url: string::String,
        first_demo_url: string::String,
        creator: address,
        reward: u64,
        status: u8,
        winner: option::Option<address>,
        deadline: u64,
        participants: vector<address>,
        dispute_deadline: u64,
        locked: bool,
        task_type: string::String,
        creator_deposit: u64,
        participant_deposits: vector<Deposit>
    }

    /// 只读视图结构体
    public struct TaskView has copy, drop, store {
        id: u64,
        title: string::String,
        ipfs_hash: string::String,
        complete_url: string::String,
        first_demo_url: string::String,
        creator: address,
        reward: u64,
        status: u8,
        winner: option::Option<address>,
        deadline: u64,
        dispute_deadline: u64,
        locked: bool,
        task_type: string::String,
        creator_deposit: u64,
    }

    /// 任务存储全局状态
    public struct TaskStorageState {
        tasks: vector<Task>,
        task_count: u64,
        task_types: vector<string::String>,
        task_verification_pending: vector<bool>,
    }

    /// 初始化（noop：去除全局对象发布以便编译）
    public fun publish_task_storage(owner: address) {
        // no-op for compilation: persistent storage is removed in this Sui-compat shim
    }

    /// 创建任务
    public fun create_task(
        owner: address,
        title: string::String,
        ipfs_hash: string::String,
        reward: u64,
        deadline: u64,
        task_type: string::String,
        creator_deposit: u64
    ) {
        // noop: persistent state removed in shim
    }

    /// 添加参与者
    public fun add_participant(owner: address, task_id: u64, participant: address, first_demo_url: string::String, deposit: u64) {
        // noop
    }

    /// 设置任务类型
    public fun set_task_type(owner: address, type_name: string::String) {
        // noop
    }

    /// 获取任务类型
    public fun get_task_type(owner: address, type_id: u64): string::String {
        // return empty string as default
        string::utf8(b"")
    }

    /// Getter 示例
    public fun get_task_creator(owner: address, task_id: u64): address {
        @0x0
    }
    public fun get_task_status(owner: address, task_id: u64): u8 {
        0
    }
    public fun get_task_winner(owner: address, task_id: u64): option::Option<address> {
        option::none<address>()
    }
    public fun get_task_deadline(owner: address, task_id: u64): u64 {
        0
    }
    public fun get_task_dispute_deadline(owner: address, task_id: u64): u64 {
        0
    }
    public fun is_task_locked(owner: address, task_id: u64): bool {
        false
    }
    public fun get_task_reward(owner: address, task_id: u64): u64 {
        0
    }
    public fun get_task_complete_url(owner: address, task_id: u64): string::String {
        string::utf8(b"")
    }
    public fun get_task_first_demo_url(owner: address, task_id: u64): string::String {
        string::utf8(b"")
    }

    /// Setter 示例
    public fun update_task_status(owner: address, task_id: u64, status: u8) {
        // noop
    }
    public fun update_task_winner(owner: address, task_id: u64, winner: option::Option<address>) {
        // noop
    }
    public fun update_task_complete_url(owner: address, task_id: u64, url: string::String) {
        // noop
    }
    public fun set_task_dispute_deadline(owner: address, task_id: u64, deadline: u64) {
        // noop
    }
    public fun lock_task(owner: address, task_id: u64) {
        // noop
    }
    public fun unlock_task(owner: address, task_id: u64) {
        // noop
    }

    /// 参与者相关
    public fun task_exists(owner: address, task_id: u64): bool {
        false
    }

    /// 任务验证状态
    public fun set_task_verification_pending(owner: address, task_id: u64, pending: bool) {
        // noop
    }

    /// 删除任务
    public fun remove_task(owner: address, task_id: u64) {
        // noop
    }

    /// 获取任务视图
    public fun get_task_view(owner: address, task_id: u64): TaskView {
        TaskView {
            id: 0,
            title: string::utf8(b""),
            ipfs_hash: string::utf8(b""),
            complete_url: string::utf8(b""),
            first_demo_url: string::utf8(b""),
            creator: @0x0,
            reward: 0,
            status: 0,
            winner: option::none<address>(),
            deadline: 0,
            dispute_deadline: 0,
            locked: false,
            task_type: string::utf8(b""),
            creator_deposit: 0,
        }
    }

    public fun get_task_participants(owner: address, task_id: u64): vector<address> {
        vector::empty<address>()
    }

    public fun get_participant_deposit(owner: address, task_id: u64, participant: address): u64 {
        0
    }
}
