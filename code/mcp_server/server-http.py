import os

from fastmcp import FastMCP

mcp = FastMCP("Order Tracking")


ORDERS = {
    "ORD-1001": {
        "status": "Shipped",
        "eta": "2026-12-21"
    },
    "ORD-1002": {
        "status": "Processing",
        "eta": "2026-12-24"
    },
    "ORD-1003": {
        "status": "Delivered",
        "eta": "2026-12-16"
    }
}


@mcp.tool
def get_order_status(order_id: str) -> dict:
    """Return order status and estimated delivery date."""

    order_id = order_id.strip().upper()
    order = ORDERS.get(order_id)

    if order is None:
        return {
            "order_id": order_id,
            "found": False
        }

    return {
        "order_id": order_id,
        "found": True,
        **order
    }


@mcp.tool
def list_pending_orders() -> list[dict]:
    """Return all orders not yet delivered."""

    return [
        {"order_id": order_id, **order}
        for order_id, order in ORDERS.items()
        if order["status"] != "Delivered"
    ]


@mcp.custom_route("/health", methods=["GET"])
async def health(request):
    return {"status": "healthy"}


if __name__ == "__main__":
    azure_host = os.getenv("WEBSITE_HOSTNAME")
    hosts = ["localhost", "127.0.0.1"]
    if azure_host:
        hosts.append(azure_host.lower())
    mcp.run(
        transport="http",
        host="0.0.0.0" if azure_host else "127.0.0.1",
        port=8000,
        path="/mcp",
        stateless_http=True,
        json_response=True,
        show_banner=False,
        host_origin_protection=True,
        allowed_hosts=hosts,
        allowed_origins=[]
    )