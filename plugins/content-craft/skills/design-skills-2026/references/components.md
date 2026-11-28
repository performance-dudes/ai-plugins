# Component Library: Alert, Badge, Modal

Purpose: Copy-paste alert, badge and <dialog> modal components.

## Contents

- [Quick Copy-Paste Components](#quick-copy-paste-components)

## Quick Copy-Paste Components

### Alert Component

```html
<div class="alert alert-info" role="alert">
  <strong>Info:</strong> This is informational.
</div>

<div class="alert alert-success">
  <strong>Success!</strong> Operation completed.
</div>

<div class="alert alert-warning">
  <strong>Warning:</strong> Please review before proceeding.
</div>

<div class="alert alert-error" role="alert">
  <strong>Error:</strong> Something went wrong.
</div>

<style>
  .alert {
    padding: 12px 16px;
    border-radius: 8px;
    border-left: 4px solid;
    margin-bottom: 1rem;
  }
  
  .alert-info {
    background: #EFF6FF;
    border-color: #0284C7;
    color: #0C4A6E;
  }
  
  .alert-success {
    background: #F0FDF4;
    border-color: #16A34A;
    color: #15803D;
  }
  
  .alert-warning {
    background: #FFFBEB;
    border-color: #D97706;
    color: #78350F;
  }
  
  .alert-error {
    background: #FEF2F2;
    border-color: #DC2626;
    color: #7F1D1D;
  }
</style>
```

### Badge Component

```html
<span class="badge">Default</span>
<span class="badge badge-primary">Primary</span>
<span class="badge badge-success">Success</span>
<span class="badge badge-warning">Warning</span>

<style>
  .badge {
    display: inline-block;
    padding: 4px 12px;
    border-radius: 9999px;
    font-size: 0.75rem;
    font-weight: 600;
    background: #E2E8F0;
    color: #1E293B;
  }
  
  .badge-primary {
    background: #DBEAFE;
    color: #1E40AF;
  }
  
  .badge-success {
    background: #DCFCE7;
    color: #166534;
  }
  
  .badge-warning {
    background: #FEF3C7;
    color: #92400E;
  }
</style>
```

### Modal/Dialog Component

```html
<button class="btn btn-primary" onclick="openModal()">Open Modal</button>

<dialog id="my-modal" class="modal">
  <div class="modal-content">
    <div class="modal-header">
      <h2>Modal Title</h2>
      <button 
        class="btn-icon" 
        aria-label="Close modal"
        onclick="document.getElementById('my-modal').close()"
      >
        ✕
      </button>
    </div>
    
    <div class="modal-body">
      <p>Modal content goes here</p>
    </div>
    
    <div class="modal-footer">
      <button class="btn btn-secondary" onclick="document.getElementById('my-modal').close()">
        Cancel
      </button>
      <button class="btn btn-primary" onclick="document.getElementById('my-modal').close()">
        Confirm
      </button>
    </div>
  </div>
</dialog>

<script>
  function openModal() {
    document.getElementById('my-modal').showModal();
  }
</script>

<style>
  .modal {
    border: none;
    border-radius: 12px;
    box-shadow: 0 20px 25px rgba(0, 0, 0, 0.15);
    max-width: 500px;
    width: 90%;
  }
  
  .modal::backdrop {
    background: rgba(0, 0, 0, 0.5);
  }
  
  .modal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1.5rem;
    border-bottom: 1px solid #E2E8F0;
  }
  
  .modal-body {
    padding: 1.5rem;
  }
  
  .modal-footer {
    display: flex;
    gap: 0.75rem;
    padding: 1.5rem;
    border-top: 1px solid #E2E8F0;
    justify-content: flex-end;
  }
</style>
```
