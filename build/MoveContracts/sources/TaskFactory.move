#[allow(duplicate_alias, unused_const, unused_variable, unused_field)]
module dandelion::TaskFactory {
    use std::vector;
    use std::string;

    /// 任务状态枚举
    const TASK_OPEN: u8 = 0;
    const TASK_IN_PROGRESS: u8 = 1;
    const TASK_SUBMITTED: u8 = 2;      // 新增：中标者已提交工作成果
    const TASK_COMPLETED: u8 = 3;
    const TASK_DISPUTED: u8 = 4;
    const TASK_CANCELLED: u8 = 5;
    const TASK_REVISION_REQUESTED: u8 = 6;  // 新增：雇主要求修改

    /// 修改意见结构体
    public struct RevisionNote has copy, drop, store {
        revision_id: u64,
        notes: string::String,
        timestamp: u64,
        requested_by: address,
    }

    /// 任务结构体
    public struct Task has copy, drop, store {
        creator: address,
        title: string::String,
        description: string::String,
        budget: u64,
        deadline: u64,
        participants: vector<address>,
        status: u8,
        winner: address,
        dispute_deadline: u64,
        locked: bool,
        submission_time: u64,          // 新增：提交时间戳
        revision_count: u64,           // 新增：修改次数
        last_revision_time: u64,       // 新增：最后修改时间
        revision_notes: vector<RevisionNote>, // 新增：修改意见历史
    }

    /// 全局状态
    public struct TaskFactoryState {
        tasks: vector<Task>,
    }

    /// 初始化（noop）
    public fun publish_task_factory(owner: address) {
        // no-op shim for compilation
    }

    /// 创建新任务
    public fun create_task(
        owner: address,
        title: vector<u8>,
        description: vector<u8>,
        budget: u64,
        deadline: u64,
    ) {
        // noop
    }

    /// 参与任务竞标
    public fun participate_task(owner: address, task_id: u64) {
        // noop
    }

    /// 选择中标者
    public fun select_winner(owner: address, task_id: u64, winner: address) {
        // noop
    }

    /// 中标者提交工作成果
    public fun submit_work(owner: address, task_id: u64) {
        // noop
    }

    /// 雇主验证并确认工作成果
    public fun approve_work(owner: address, task_id: u64) {
        // noop
    }

    /// 雇主拒绝工作成果并要求修改
    public fun request_revision(owner: address, task_id: u64, revision_notes: vector<u8>) {
        // noop
    }

    /// 开始争议
    public fun start_dispute(owner: address, task_id: u64, dispute_deadline: u64) {
        // noop
    }

    /// 解决争议
    public fun resolve_dispute(owner: address, task_id: u64, final_winner: address) {
        // noop
    }

    /// 完成任务（保留原有函数以兼容）
    public fun complete_task(owner: address, task_id: u64) {
        // noop
    }

    /// 取消任务
    public fun cancel_task(owner: address, task_id: u64) {
        // noop
    }

    /// 获取任务提交信息
    public fun get_submission_info(owner: address, task_id: u64): (u64, u64, u64) {
        (0,0,0)
    }

    /// 获取修改意见历史
    public fun get_revision_notes(owner: address, task_id: u64): vector<RevisionNote> {
        vector::empty<RevisionNote>()
    }

    /// 检查任务是否可以提交工作
    public fun can_submit_work(owner: address, task_id: u64): bool {
        false
    }

    /// 检查任务是否可以验证
    public fun can_verify_work(owner: address, task_id: u64): bool {
        false
    }

    /// 检查任务是否已过期
    public fun is_task_expired(owner: address, task_id: u64): bool {
        false
    }

    /// Getter 函数
    public fun get_all_tasks(owner: address): vector<Task> {
        vector::empty<Task>()
    }

    public fun get_task(owner: address, task_id: u64): Task {
        // return a default empty Task
        Task {
            creator: @0x0,
            title: string::utf8(b""),
            description: string::utf8(b""),
            budget: 0,
            deadline: 0,
            participants: vector::empty<address>(),
            status: TASK_OPEN,
            winner: @0x0,
            dispute_deadline: 0,
            locked: false,
            submission_time: 0,
            revision_count: 0,
            last_revision_time: 0,
            revision_notes: vector::empty<RevisionNote>(),
        }
    }

    /// View 函数 - 用于前端调用
    #[view]
    public fun view_get_all_tasks(owner: address): vector<Task> {
        vector::empty<Task>()
    }

    #[view]
    public fun view_get_task(owner: address, task_id: u64): Task {
        get_task(owner, task_id)
    }

    #[view]
    public fun view_get_submission_info(owner: address, task_id: u64): (u64, u64, u64) {
        get_submission_info(owner, task_id)
    }

    #[view]
    public fun view_get_revision_notes(owner: address, task_id: u64): vector<RevisionNote> {
        get_revision_notes(owner, task_id)
    }

    #[view]
    public fun view_can_submit_work(owner: address, task_id: u64): bool {
        can_submit_work(owner, task_id)
    }

    #[view]
    public fun view_can_verify_work(owner: address, task_id: u64): bool {
        can_verify_work(owner, task_id)
    }

    #[view]
    public fun view_is_task_expired(owner: address, task_id: u64): bool {
        is_task_expired(owner, task_id)
    }
}
