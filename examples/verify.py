"""运行 python3 examples/verify.py 核验第 5 章中的十个独立示例。"""
import sqlite3
import sys
import unittest
from contextlib import closing

from booking import book, cancel, connect, query

# 种子记录是否存在、操作、输入值、预期返回值、预期剩余预约。
CASES = [
    (False, query,  ("A1",),      "空闲",     []),
    (True,  query,  ("A1",),      "已占用",   [("A1", "甲")]),
    (False, book,   ("A1", "甲"), "预约成功", [("A1", "甲")]),
    (True,  book,   ("A1", "乙"), "时段冲突", [("A1", "甲")]),
    (False, book,   ("", "甲"),   "缺少参数", []),
    (False, book,   ("B9", "甲"), "无效时段", []),
    (True,  book,   ("A2", "乙"), "预约成功", [("A1", "甲"), ("A2", "乙")]),
    (True,  cancel, ("A1", "甲"), "取消成功", []),
    (True,  cancel, ("A1", "乙"), "未取消",   [("A1", "甲")]),
    (False, cancel, ("A1", "甲"), "未取消",   []),
]


def run_case(seed, action, args, expected, remaining):
    def check(case):
        with closing(connect()) as db:
            if seed:
                case.assertEqual(book(db, "A1", "甲"), "预约成功")
            result = action(db, *args)
            rows = db.execute("SELECT * FROM booking ORDER BY slot").fetchall()
            case.assertEqual(result, expected)
            case.assertEqual(rows, remaining)
            print(case._testMethodName, result, rows, "通过")
    return check


class BookingTest(unittest.TestCase):
    pass


if __name__ == "__main__":
    print("Python", sys.version.split()[0], "SQLite", sqlite3.sqlite_version)
    for n, data in enumerate(CASES, 1):
        setattr(BookingTest, "test_%02d" % n, run_case(*data))
    unittest.main()
