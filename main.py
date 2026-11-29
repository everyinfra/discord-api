"""Discord API 示例（Discord API in Python）。

  python main.py search gaming --out servers.csv # 搜服务器 / search servers
  python main.py directory --out directory.csv   # 服务器目录 / directory
  python main.py server discord.gg/limewire      # 服务器资料 / server detail
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search", help="按关键词搜公开服务器 / search public servers")
    s.add_argument("keyword")
    d = sub.add_parser("directory", help="服务器目录 / server directory")
    d.add_argument("--category", help="目录分类 / directory category")
    se = sub.add_parser("server", help="用邀请链接读服务器资料 / server from an invite")
    se.add_argument("invite")
    for x in (s, d, se):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "search":
        rows, charged = fetch("search", {"keyword": a.keyword})
    elif a.cmd == "directory":
        params = {**({"category": a.category} if a.category else {})}
        rows, charged = fetch("directory", params)
    else:
        rows, charged = fetch("server", {"invite": a.invite})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
