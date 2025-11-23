import React, { useState } from 'react'
import { JsonRpcProvider, RawSigner, Ed25519Keypair, fromB64 } from '@mysten/sui.js'

const RPC_URL = 'https://fullnode.devnet.sui.io:443'
const PACKAGE_ID = '0xea50440b7b56574fc938e9091980a6909c5dc20c71034a7e64095715b4803801'
const MODULE = 'TaskStorage'

function App() {
  const [rpcUrl, setRpcUrl] = useState(RPC_URL)
  const [address, setAddress] = useState('')
  const [privateKeyBase64, setPrivateKeyBase64] = useState('')
  const [output, setOutput] = useState('')

  const provider = new JsonRpcProvider(rpcUrl)

  function log(msg) {
    setOutput((s) => `${new Date().toLocaleTimeString()} - ${msg}\n` + s)
  }

  async function getSigner() {
    if (!privateKeyBase64) return null
    try {
      const bytes = fromB64(privateKeyBase64)
      const kp = Ed25519Keypair.fromSecretKey(bytes)
      const signer = new RawSigner(kp, provider)
      return signer
    } catch (e) {
      log('Invalid base64 private key')
      return null
    }
  }

  // Example: publish_task_storage(owner: address)
  async function publishTaskStorage() {
    const signer = await getSigner()
    if (!signer) { log('No signer available'); return }
    try {
      const tx = await signer.signAndExecuteTransaction({
        kind: 'publish',
        // using provider's publish is not available here; we call client publish outside
      })
      log('Publish invoked: ' + JSON.stringify(tx))
    } catch (e) {
      log('Publish failed: ' + e.toString())
    }
  }

  // Example call to a read function via RPC: get_task_status(owner, task_id)
  async function callGetTaskStatus() {
    try {
      // Using RPC to call view function via dev-inspect is not trivial here.
      // We'll use a simple approach: call `call` with arguments (requires signer)
      const signer = await getSigner()
      if (!signer) { log('No signer for call'); return }
      const res = await signer.executeMoveCall({
        packageObjectId: PACKAGE_ID,
        module: MODULE,
        function: 'get_task_status',
        typeArguments: [],
        arguments: [address || (await signer.getAddress()), '1'],
        gasBudget: 100000
      })
      log('get_task_status result: ' + JSON.stringify(res))
    } catch (e) {
      log('Call failed: ' + e.toString())
    }
  }

  // Example: create_task(owner: address, title: string, reward: u64)
  async function createTask() {
    const signer = await getSigner()
    if (!signer) { log('No signer for create_task'); return }
    try {
      const title = prompt('Task title', 'Example task')
      const reward = Number(prompt('Reward (u64)', '1000'))
      if (!title) return
      const res = await signer.executeMoveCall({
        packageObjectId: PACKAGE_ID,
        module: MODULE,
        function: 'create_task',
        typeArguments: [],
        arguments: [address || (await signer.getAddress()), title, reward.toString()],
        gasBudget: 200000
      })
      log('create_task tx: ' + JSON.stringify(res))
    } catch (e) {
      log('create_task failed: ' + e.toString())
    }
  }

  async function refreshAddressFromKey() {
    const signer = await getSigner()
    if (!signer) return
    const addr = await signer.getAddress()
    setAddress(addr)
    log('Using address ' + addr)
  }

  return (
    <div className="app">
      <h1>MoveContracts Frontend (devnet)</h1>
      <div className="row">
        <label>RPC URL</label>
        <input value={rpcUrl} onChange={(e) => setRpcUrl(e.target.value)} style={{width: '520px'}} />
      </div>

      <div className="row">
        <label>Private key (base64) — dev only</label>
        <input value={privateKeyBase64} onChange={(e) => setPrivateKeyBase64(e.target.value)} style={{width: '520px'}} />
        <button onClick={refreshAddressFromKey}>Load Address</button>
      </div>

      <div className="row">
        <label>Address</label>
        <input value={address} onChange={(e) => setAddress(e.target.value)} style={{width: '520px'}} />
      </div>

      <h2>TaskStorage Actions</h2>
      <div className="buttons">
        <button onClick={publishTaskStorage}>publish_task_storage(owner)</button>
        <button onClick={createTask}>create_task(owner, title, reward)</button>
        <button onClick={callGetTaskStatus}>get_task_status(owner, task_id)</button>
      </div>

      <h2>Log</h2>
      <pre className="log">{output}</pre>
    </div>
  )
}

export default App
