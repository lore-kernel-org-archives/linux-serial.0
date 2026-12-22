Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907918;
	b=ULuxp9/sNkojFY5jjpNqqBc4k+yP+YPTrF0NbHbY8RkwbM5j7YMBYmjd+/Vu8kXB4al4
	 GQldU9DJ3uqXpDLvq2YmB8lc3lUDsXpG+pWKvFACBiQGqL2HsVuEzm4AnVqNLBQUpOo6c
	 OIGIihr3shub9mEX1TEOjqLbq2fMFsQ5ueCTzSVGfX1IvH7x1SrNeVHQ0WQ/wn/iMBXXn
	 7XIJn2nKzSoXa47IPcP8/5lOxUlruf988JrQ/zO80TQHAp+vxbPgdyT+zhSTGpS3Edb9p
	 MtnXOW2EDugxwnNnyXHPxlOFzaShST/Rbc2EXqLOGmWBTukmPkFgioGAuMM3U1t1M8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907918;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xFfTIhKDJhi6f8IgrjtXr9LURr4D3ep8W5D/6J4ig2g=;
	b=dHjYfm9R1+0xLxZ2ANL50hGlfyDp8BFieD6EHfHJ3yquVDJaDLXWEvvkTpbYjHySVhsy
	 amyxwxf4mQj+0KlaFIHGJ/itEHg4YaXWBCp1Tfj9fZRsQIT5XaxSGBzss6LRhbcqdZupZ
	 LfwWun/tPtMfAIIUUaMcMRivyfqvJeZKFcgom7tUBb0e/kdSuISNNwOdAFYWHL31Xk1+n
	 4mx/ZPOBBAhxRD/uCeVXdoXPvUYKil9sqwZ3bBjGHGMzgjlwa+MlIy6x4kSpo3UG67e++
	 N5rT0A2FJ7y/CTmKxMkN1nvQK5akl+/79Dnk3K+Mkv3UWxZwioxiIcGRe4xeGVX1qtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5GYpNz1;
	arc=none smtp.remote-ip=91.218.175.56
Received: from mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F36C606A33B
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 02:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F36C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J5GYpNz1
X-Envelope-To: linux-serial@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6rRzi0SwGbwaaokUTZAt1CBh1EHs9l+VaRmT0jxdEfg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907915; v=1; x=1798512715;
 b=J5GYpNz1HQ9wt2vRZ6ZdFieZRiQSXJd4/eMfOn2HvRrO/g1os6TtD7O2DqGeNuJOYUu3rekx
 mAEErjaP+08QNeRdrFAlRhS0pVwXVOGwrc00UZHpOgTYzSpSWrvBskFhyqJF83xH98hUYS4bibx
 bhz+QUaeviTqYa6MqG9AGzXA=
X-Envelope-To: linux-serial@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3e0e0544dfa8c78d;
	Tue, 22 Dec 2026 02:51:55 +0000
X-Mizu-Trace-ID: 3e0e0544dfa8c78d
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
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Subject: [PATCH v2 2/2] printk: use READ_ONCE()/WRITE_ONCE() for console loglevel
Date: Tue, 22 Dec 2026 11:51:17 +0900
Message-ID: <20261222025117.1129131-3-xuanqiang.luo@linux.dev>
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

console_loglevel, minimum_console_loglevel, and force_minimum_loglevel
are read without locking in suppress_message_printing() and other printk
paths, while being updated concurrently via syslog(2),
/proc/sys/kernel/printk (which already uses WRITE_ONCE() in
proc_dointvec()), SysRq, and console_verbose().

Annotate these lockless reads and writes in kernel/printk/printk.c --
along with the console_printk[] read snapshot in
printk_sysctl_set_loglvl() -- with READ_ONCE()/WRITE_ONCE() to prevent
load/store tearing and compiler reloading.

Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
---
 kernel/printk/printk.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 23e3ab1cd98f..d69b0db05094 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1288,7 +1288,7 @@ static bool __read_mostly force_minimum_loglevel;
 
 static void clear_force_minimum_loglevel(void)
 {
-	force_minimum_loglevel = false;
+	WRITE_ONCE(force_minimum_loglevel, false);
 }
 
 static bool suppress_message_printing(int level)
@@ -1299,10 +1299,10 @@ static bool suppress_message_printing(int level)
 	if (unlikely(ignore_loglevel))
 		return false;
 
-	if (unlikely(force_minimum_loglevel))
-		check_console_loglevel = minimum_console_loglevel;
+	if (unlikely(READ_ONCE(force_minimum_loglevel)))
+		check_console_loglevel = READ_ONCE(minimum_console_loglevel);
 	else
-		check_console_loglevel = console_loglevel;
+		check_console_loglevel = READ_ONCE(console_loglevel);
 
 	return level >= check_console_loglevel;
 }
@@ -1799,21 +1799,25 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		break;
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
-		force_minimum_loglevel = true;
+		WRITE_ONCE(force_minimum_loglevel, true);
 		break;
 	/* Enable logging to console */
 	case SYSLOG_ACTION_CONSOLE_ON:
 		clear_force_minimum_loglevel();
 		break;
 	/* Set level of messages printed to console */
-	case SYSLOG_ACTION_CONSOLE_LEVEL:
+	case SYSLOG_ACTION_CONSOLE_LEVEL: {
+		int min_loglevel;
+
 		if (len < 1 || len > 8)
 			return -EINVAL;
-		if (len < minimum_console_loglevel)
-			len = minimum_console_loglevel;
+		min_loglevel = READ_ONCE(minimum_console_loglevel);
+		if (len < min_loglevel)
+			len = min_loglevel;
 		/* Implicitly re-enable logging to console */
 		set_console_loglevel_force(len);
 		break;
+	}
 	/* Number of chars in the log buffer */
 	case SYSLOG_ACTION_SIZE_UNREAD:
 		mutex_lock(&syslog_lock);
@@ -1873,12 +1877,13 @@ int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
 	int err;
 
 	if (!write) {
-		if (force_minimum_loglevel) {
+		if (READ_ONCE(force_minimum_loglevel)) {
+			int min_loglevel = READ_ONCE(minimum_console_loglevel);
 			int val[ARRAY_SIZE(console_printk)] = {
-				minimum_console_loglevel,
-				default_message_loglevel,
-				minimum_console_loglevel,
-				default_console_loglevel,
+				min_loglevel,
+				READ_ONCE(default_message_loglevel),
+				min_loglevel,
+				READ_ONCE(default_console_loglevel),
 			};
 			const struct ctl_table tmp = {
 				.data = val,
@@ -2828,13 +2833,13 @@ static bool printk_console_no_auto_verbose;
  */
 void set_console_loglevel_force(int level)
 {
-	console_loglevel = level;
+	WRITE_ONCE(console_loglevel, level);
 	clear_force_minimum_loglevel();
 }
 
 void console_verbose(void)
 {
-	if (console_loglevel && !printk_console_no_auto_verbose)
+	if (READ_ONCE(console_loglevel) && !printk_console_no_auto_verbose)
 		set_console_loglevel_force(CONSOLE_LOGLEVEL_MOTORMOUTH);
 }
 EXPORT_SYMBOL_GPL(console_verbose);
-- 
2.43.0

