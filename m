Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907908;
	b=HsRRTVfKBLzjWpQOnjHlM/vc/WPVb7gN4lYQ8PUfJ1JRsKbdDG5hj5K9nJBei5fhzoV8
	 agdTWmoUL785EaVYeNGT8Llhn0I904pzKLQCdWIuQG4iEjtUuPd3bTq5Ct/QUIx9MBcz8
	 KxNnHemXDbRRI7BR6KF16bRXNVkd1rKvuZlucUZi1BPKbeqDHVdylyvk/Zbd/A/2I05Pp
	 eTyZWgd9MmSe6UEm4YOVjKOZYISC7IGor74wokPRoL+gmOEkbMYZl+x9MPg2y5eNL5Fa/
	 JebyK1iZf+Qd6hAkkvDkq6ldjPBo9lfMFWncs2CqNqfRmRopX7oRsb3BZBJGpqBQfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907908;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rrWPpjxgWn9SIMSArnEe4Z/5YloEnu87UXXTooZdysM=;
	b=R9mg6hPyuXRXtnjawo0dQF0y2SwmEDYHRKgzbekA0tnksdCCVGVBGbjNsBFyb2uk4Ks5
	 MGnDGf9lAopxmJDZAnirpG45jHIqdm4gkqiKdxT5EHgWNI0xmbMuWRwkAjgPX1uvUPz+T
	 5rqEU4QembSrNPH7kXl7HxYbHCAXKTjY72Qw5tnYAZ6RJivUdcbojPBhVYww1LlFE6/vv
	 Dgpt2dkZVl+sBYgWvRf9e5EqCB8Lv83/qAVddFkobJ+ssEVsYxkkhwCXabUw9QmRtldGz
	 sBH+ClMBGzeHjfms+U8Y135EZGrPD7z+wnmb+5nniORHO/L47Sq2mB0LVuB0plcYfgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YPXN9mtP;
	arc=none smtp.remote-ip=95.215.58.236
Received: from mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C2B606A33D
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 02:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C2B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YPXN9mtP
X-Envelope-To: linux-serial@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qyv0tihfvC8Mo2rlx/IrUlCTv/yt3lozo2axEpr64Uo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907905; v=1; x=1798512705;
 b=YPXN9mtP0llvHPhmVZO8DozQv3ywMeu1W6hniJP8vm6N8olmyqUK6ZXXKQ4ydy129O5COzUS
 WOpYUfXy/0qRzapZraoFuxzIDPMQ4uI8/4jCLJox/EazhhkK3FloHlkKCMjhdBLhRg7hRL3E7qk
 kwHeA6XwxhIlEZuW6ZB4vu5o=
X-Envelope-To: linux-serial@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2791e0f3520fb46e;
	Tue, 22 Dec 2026 02:51:45 +0000
X-Mizu-Trace-ID: 2791e0f3520fb46e
X-Migadu-Flow: FLOW_OUT
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
To: printk@lists.linux.dev,
	Petr Mladek <pmladek@suse.com>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Joel Granados <joel.granados@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] printk: replace saved_console_loglevel with force_minimum_loglevel
Date: Tue, 22 Dec 2026 11:51:16 +0900
Message-ID: <20261222025117.1129131-2-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
References: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

When console logging is temporarily disabled via syslog(2)
SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
do_syslog() stores console_loglevel in saved_console_loglevel and later
restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
plymouth-quit).

Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
re-enabling logging") clears saved_console_loglevel on
SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
implicitly re-enables console logging. However, other paths that update
console_loglevel -- including /proc/sys/kernel/printk, console_verbose(),
and SysRq -- leave saved_console_loglevel stale. If systemd-sysctl sets
kernel.printk (e.g., "4 4 1 7") while console logging is disabled during
boot, a later SYSLOG_ACTION_CONSOLE_ON silently overwrites
console_loglevel back to the old saved value (e.g., 7), flooding slow
serial consoles with notice/info messages.

Replace saved_console_loglevel with a boolean force_minimum_loglevel flag
checked in suppress_message_printing() (after ignore_loglevel, preserving
its precedence). SYSLOG_ACTION_CONSOLE_OFF sets the flag and
SYSLOG_ACTION_CONSOLE_ON clears it without modifying console_loglevel,
avoiding stale saved state and needing no extra locking.

Introduce set_console_loglevel_force() to update console_loglevel and
clear force_minimum_loglevel, and use it in SYSLOG_ACTION_CONSOLE_LEVEL,
console_verbose(), and SysRq handlers. Wrap /proc/sys/kernel/printk in
printk_sysctl_set_loglvl() to clear force_minimum_loglevel on successful
writes and report minimum_console_loglevel on reads while the override is
active, preserving the existing userspace behavior.

Fixes: 1aaad49e856c ("printk: Restore previous console_loglevel when re-enabling logging")
Suggested-by: Petr Mladek <pmladek@suse.com>
Cc: stable@vger.kernel.org
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 drivers/tty/sysrq.c      |  8 ++--
 include/linux/printk.h   |  1 +
 kernel/printk/internal.h |  2 +
 kernel/printk/printk.c   | 87 ++++++++++++++++++++++++++++++++++------
 kernel/printk/sysctl.c   |  2 +-
 5 files changed, 83 insertions(+), 17 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b496..1e0bc5047ee2 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -102,9 +102,9 @@ static void sysrq_handle_loglevel(u8 key)
 {
 	u8 loglevel = key - '0';
 
-	console_loglevel = CONSOLE_LOGLEVEL_DEFAULT;
+	set_console_loglevel_force(CONSOLE_LOGLEVEL_DEFAULT);
 	pr_info("Loglevel set to %u\n", loglevel);
-	console_loglevel = loglevel;
+	set_console_loglevel_force(loglevel);
 }
 static const struct sysrq_key_op sysrq_loglevel_op = {
 	.handler	= sysrq_handle_loglevel,
@@ -373,7 +373,7 @@ static void send_sig_all(int sig)
 static void sysrq_handle_term(u8 key)
 {
 	send_sig_all(SIGTERM);
-	console_loglevel = CONSOLE_LOGLEVEL_DEBUG;
+	set_console_loglevel_force(CONSOLE_LOGLEVEL_DEBUG);
 }
 static const struct sysrq_key_op sysrq_term_op = {
 	.handler	= sysrq_handle_term,
@@ -430,7 +430,7 @@ static const struct sysrq_key_op sysrq_thaw_op = {
 static void sysrq_handle_kill(u8 key)
 {
 	send_sig_all(SIGKILL);
-	console_loglevel = CONSOLE_LOGLEVEL_DEBUG;
+	set_console_loglevel_force(CONSOLE_LOGLEVEL_DEBUG);
 }
 static const struct sysrq_key_op sysrq_kill_op = {
 	.handler	= sysrq_handle_kill,
diff --git a/include/linux/printk.h b/include/linux/printk.h
index f594c1266bfd..6e35c5eaac8e 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -74,6 +74,7 @@ extern int console_printk[];
 #define default_console_loglevel (console_printk[3])
 
 extern void console_verbose(void);
+void set_console_loglevel_force(int level);
 
 /* strlen("ratelimit") + 1 */
 #define DEVKMSG_STR_MAX_SIZE 10
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe..8bae853c64b7 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -10,6 +10,8 @@
 void __init printk_sysctl_init(void);
 int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
 			      void *buffer, size_t *lenp, loff_t *ppos);
+int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
+			     void *buffer, size_t *lenp, loff_t *ppos);
 #else
 #define printk_sysctl_init() do { } while (0)
 #endif
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..23e3ab1cd98f 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1284,9 +1284,27 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
+static bool __read_mostly force_minimum_loglevel;
+
+static void clear_force_minimum_loglevel(void)
+{
+	force_minimum_loglevel = false;
+}
+
 static bool suppress_message_printing(int level)
 {
-	return (level >= console_loglevel && !ignore_loglevel);
+	int check_console_loglevel;
+
+	/* ignore_loglevel has historically the highest priority */
+	if (unlikely(ignore_loglevel))
+		return false;
+
+	if (unlikely(force_minimum_loglevel))
+		check_console_loglevel = minimum_console_loglevel;
+	else
+		check_console_loglevel = console_loglevel;
+
+	return level >= check_console_loglevel;
 }
 
 #ifdef CONFIG_BOOT_PRINTK_DELAY
@@ -1741,7 +1759,6 @@ int do_syslog(int type, char __user *buf, int len, int source)
 {
 	struct printk_info info;
 	bool clear = false;
-	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
 	int error;
 
 	error = check_syslog_permissions(type, source);
@@ -1782,16 +1799,11 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		break;
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
-		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
-			saved_console_loglevel = console_loglevel;
-		console_loglevel = minimum_console_loglevel;
+		force_minimum_loglevel = true;
 		break;
 	/* Enable logging to console */
 	case SYSLOG_ACTION_CONSOLE_ON:
-		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
-			console_loglevel = saved_console_loglevel;
-			saved_console_loglevel = LOGLEVEL_DEFAULT;
-		}
+		clear_force_minimum_loglevel();
 		break;
 	/* Set level of messages printed to console */
 	case SYSLOG_ACTION_CONSOLE_LEVEL:
@@ -1799,9 +1811,8 @@ int do_syslog(int type, char __user *buf, int len, int source)
 			return -EINVAL;
 		if (len < minimum_console_loglevel)
 			len = minimum_console_loglevel;
-		console_loglevel = len;
 		/* Implicitly re-enable logging to console */
-		saved_console_loglevel = LOGLEVEL_DEFAULT;
+		set_console_loglevel_force(len);
 		break;
 	/* Number of chars in the log buffer */
 	case SYSLOG_ACTION_SIZE_UNREAD:
@@ -1855,6 +1866,43 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
 	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
 }
 
+#ifdef CONFIG_SYSCTL
+int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
+			     void *buffer, size_t *lenp, loff_t *ppos)
+{
+	int err;
+
+	if (!write) {
+		if (force_minimum_loglevel) {
+			int val[ARRAY_SIZE(console_printk)] = {
+				minimum_console_loglevel,
+				default_message_loglevel,
+				minimum_console_loglevel,
+				default_console_loglevel,
+			};
+			const struct ctl_table tmp = {
+				.data = val,
+				.maxlen = sizeof(val),
+			};
+
+			return proc_dointvec(&tmp, write, buffer, lenp, ppos);
+		}
+		return proc_dointvec(table, write, buffer, lenp, ppos);
+	}
+
+	err = proc_dointvec(table, write, buffer, lenp, ppos);
+	/*
+	 * Implicitly re-enable logging to console on a successful write.
+	 * Note that ignored non-zero-offset writes under SYSCTL_WRITES_STRICT
+	 * also return 0 with a non-zero *lenp.
+	 */
+	if (!err && *lenp)
+		clear_force_minimum_loglevel();
+
+	return err;
+}
+#endif /* CONFIG_SYSCTL */
+
 /*
  * Special console_lock variants that help to reduce the risk of soft-lockups.
  * They allow to pass console_lock to another printk() call using a busy wait.
@@ -2521,6 +2569,7 @@ static bool __pr_flush(struct console *con, int timeout_ms, bool reset_on_progre
 static u64 syslog_seq;
 
 static bool __pr_flush(struct console *con, int timeout_ms, bool reset_on_progress) { return true; }
+static void clear_force_minimum_loglevel(void) { }
 
 #endif /* CONFIG_PRINTK */
 
@@ -2769,10 +2818,24 @@ MODULE_PARM_DESC(console_suspend, "suspend console during suspend"
 
 static bool printk_console_no_auto_verbose;
 
+/**
+ * set_console_loglevel_force - update console_loglevel and clear overrides
+ * @level: new console_loglevel value
+ *
+ * Update console_loglevel and clear any temporary loglevel override
+ * (such as SYSLOG_ACTION_CONSOLE_OFF) so @level takes effect immediately.
+ * Note that ignore_loglevel still takes precedence.
+ */
+void set_console_loglevel_force(int level)
+{
+	console_loglevel = level;
+	clear_force_minimum_loglevel();
+}
+
 void console_verbose(void)
 {
 	if (console_loglevel && !printk_console_no_auto_verbose)
-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
+		set_console_loglevel_force(CONSOLE_LOGLEVEL_MOTORMOUTH);
 }
 EXPORT_SYMBOL_GPL(console_verbose);
 
diff --git a/kernel/printk/sysctl.c b/kernel/printk/sysctl.c
index f15732e93c2e..a2c204320898 100644
--- a/kernel/printk/sysctl.c
+++ b/kernel/printk/sysctl.c
@@ -25,7 +25,7 @@ static const struct ctl_table printk_sysctls[] = {
 		.data		= &console_loglevel,
 		.maxlen		= 4*sizeof(int),
 		.mode		= 0644,
-		.proc_handler	= proc_dointvec,
+		.proc_handler	= printk_sysctl_set_loglvl,
 	},
 	{
 		.procname	= "printk_ratelimit",
-- 
2.43.0

