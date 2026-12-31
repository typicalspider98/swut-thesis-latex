"""独立的课堂示例。只用 Python 标准库，在内存中执行，不读写学生数据库。"""
import sqlite3


def connect():
    db = sqlite3.connect(":memory:")
    db.execute("CREATE TABLE booking(slot TEXT PRIMARY KEY NOT NULL,"
               "owner TEXT NOT NULL)")
    return db


def query(db, slot):
    sql = "SELECT owner FROM booking WHERE slot = ?"
    row = db.execute(sql, (slot,)).fetchone()
    return "已占用" if row else "空闲"


def book(db, slot, user):
    if not slot or not user:
        return "缺少参数"
    if slot not in ("A1", "A2"):
        return "无效时段"
    try:
        with db:
            sql = "INSERT INTO booking VALUES (?, ?)"
            db.execute(sql, (slot, user))
    except sqlite3.IntegrityError:
        # 该示例中输入已排除空值，剩余约束为时段主键。
        return "时段冲突"
    return "预约成功"


def cancel(db, slot, user):
    with db:
        sql = ("DELETE FROM booking "
               "WHERE slot = ? AND owner = ?")
        count = db.execute(sql, (slot, user)).rowcount
    return "取消成功" if count else "未取消"
