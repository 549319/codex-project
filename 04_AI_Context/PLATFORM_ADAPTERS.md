# AI Platform Adapters

This file records how each AI platform is connected. Do not put credentials here.

| Platform | Access method | Configured? | Notes |
|---|---|---|---|
| ChatGPT | manual file upload / approved connector / MCP where available | no | Platform memory is separate from this vault. |
| Claude | manual file upload / approved connector / MCP where available | no | Verify current product capabilities before setup. |
| Gemini | manual file upload / approved connector / MCP where available | no | Verify current product capabilities before setup. |
| Local agents | local filesystem permissions / MCP | no | Grant least-privilege access. |

## Connection checklist
- [ ] Confirm platform supports the intended access method.
- [ ] Grant read-only access first.
- [ ] Test with a non-sensitive sample note.
- [ ] Enable write access only if necessary.
- [ ] Review logs and permissions periodically.
