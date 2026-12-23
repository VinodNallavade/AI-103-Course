from fastmcp import FastMCP


mcp= FastMCP(name= "demo")


@mcp.tool()
def greet(name : str):
    return f"Hello {name} !"


@mcp.tool()
def greetcount(count : int):
    return f"Count is {count}"    


if __name__ == "__main__":
    mcp.run()

    # host  claude , github copilot, agent, copilot studio agent, foundarysdk
    # client use for our development
    #npx @modelcontextprotocol/inspector





    # 