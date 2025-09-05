from fastapi import APIRouter
router = APIRouter()

@router.get("/_ping")
def _ping():
    return {"ok": True}
