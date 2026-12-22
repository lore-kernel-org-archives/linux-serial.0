Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907897;
	b=cABlTJIGV4Cy9jCok16+l9e0BF9jso6RNiF3X2H3K0hscZrsa/Q/fTVXBSaEXM9ihZKi
	 GAXY8l+0sr5EY/3Z2JkkNpU228xvK8kMCn/nYQhcZnUf3vq2c5JRjoRYC7I21ZX9fvbey
	 JZKhkuzfHiUahNvepjAQ6AmVupBVZ42jD+zwAXuQizgXa4MjiWP5dW9ICqQor+GhQGExq
	 7giaZy5Z+d9ed5UZPSfdjawiny0Y6NQho0Ehx5DZmzphSoKvlkSpgkL+Yppojc+e+ht6F
	 3QXxasW9qg1yUj5wlbjAcLsTT/topAxjYD5zPih3Q8GqhTjPlh2pl7ahvDjC+/eaT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907897;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HYqwl4e/Fl8eVulCbGSecQuH7R9VwBkJAk6UN0Owq/A=;
	b=HvnOWxVWIQvy90BsAjo07nDwYyJOYnzpb1gBpfOVctUipol8VWN3BhrXk0SxBqFusCcy
	 KyTLW5qx97vY1jgqff4j57HblWKi+Q2VA/zgV/Gv9TS+sgJpiME9xNCjpWSl98Bw8CpzA
	 akNw1BGJH0FXPa34U5vJ2ytl1orHjyp3Qo9sUIn913pyrpJ8UBYXDpFwjL/Eu7GZojuJY
	 zeAw8QQNMTpbL4GzyJGg3coFEJG2gefsjPUz/qXqMY3qRdxObd+/0GuUsbgZq7QBVis7H
	 QrWg+R94gbeo4FlUY4XyQ1jhvMHHN0tiPHU9ZoxHwN0TfoswMxV7Bz+VagXnrbtZVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V+FAi6lq;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1458606A337
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1458606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V+FAi6lq
X-Envelope-To: linux-serial@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pSBQZ9EEXidm/Oi33yZVQ+CL56u3hpvISW18y2ham/g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797907893; v=1; x=1798512693;
 b=V+FAi6lqh+1PbYqKFdva+0DqcH37K37PEfmalK9kJM1tMULKWANiSHCTe4s9xU8VI8cXmBzk
 U9qjZrFmGgKZQEPBkVuNCFse0d7hqS56/T+bC3C0RiVRhqTxuJd5vqBgg0dQnPIicPe7ZgKiuk9
 p2Hz9e7j2w3+BVLqT7HlnX6s=
X-Envelope-To: linux-serial@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34fa83d3c4135e38;
	Tue, 22 Dec 2026 02:51:33 +0000
X-Mizu-Trace-ID: 34fa83d3c4135e38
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
Subject: [PATCH v2 0/2] printk: replace saved_console_loglevel with force_minimum_loglevel
Date: Tue, 22 Dec 2026 11:51:15 +0900
Message-ID: <20261222025117.1129131-1-xuanqiang.luo@linux.dev>
X-Mailer: git-send-email 2.43.0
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
do_syslog() saves console_loglevel in saved_console_loglevel and restores
it on SYSLOG_ACTION_CONSOLE_ON.

Paths that update console_loglevel outside SYSLOG_ACTION_CONSOLE_LEVEL --
such as /proc/sys/kernel/printk, console_verbose(), and SysRq -- leave
saved_console_loglevel stale, so a later SYSLOG_ACTION_CONSOLE_ON silently
overwrites console_loglevel back to the old saved value.

This series replaces saved_console_loglevel with a lockless
force_minimum_loglevel flag and annotates the lockless console loglevel
accesses.

Patch 1 replaces saved_console_loglevel with force_minimum_loglevel and
set_console_loglevel_force(), updates SYSLOG_ACTION_CONSOLE_LEVEL,
console_verbose(), and SysRq to use it, and wraps /proc/sys/kernel/printk
in printk_sysctl_set_loglvl().

Patch 2 annotates the lockless console loglevel reads and writes in
kernel/printk/printk.c with READ_ONCE()/WRITE_ONCE().

Note on proc_dointvec(): it has been about two weeks since the
proc_dointvec() discussion [1], and Chris Down is also preparing
per-console loglevel v10 touching the same do_syslog() paths, so I am
sending v2 now with the (!err && *lenp) check in
printk_sysctl_set_loglvl() without modifying kernel/sysctl.c. If Joel
has any concerns or prefers a different approach, I can update it.

[1] https://lore.kernel.org/all/axlAOu2qgckvwWHi@pathway/
---
Changes:
v2:
  Patch 1:
  - Replace saved_console_loglevel and the mutex with a lockless
    force_minimum_loglevel flag and set_console_loglevel_force(),
    converting SYSLOG_ACTION_CONSOLE_LEVEL, console_verbose(), and SysRq
    handlers to use it. (Suggested by Petr Mladek.)
  - Report minimum_console_loglevel on /proc/sys/kernel/printk reads
    while force_minimum_loglevel is set to preserve existing read
    behavior.
  - Simplify the write check in printk_sysctl_set_loglvl() to
    (!err && *lenp). (Petr Mladek)
  - Simplify the commit message. (Petr Mladek)

  Patch 2 (new):
  - Split READ_ONCE()/WRITE_ONCE() annotations for lockless console
    loglevel accesses into a separate patch with the lockless-reader
    rationale. (Petr Mladek)

v1: https://lore.kernel.org/all/20261127071548.333115-1-xuanqiang.luo@linux.dev/

Xuanqiang Luo (2):
  printk: replace saved_console_loglevel with force_minimum_loglevel
  printk: use READ_ONCE()/WRITE_ONCE() for console loglevel

 drivers/tty/sysrq.c      |   8 ++--
 include/linux/printk.h   |   1 +
 kernel/printk/internal.h |   2 +
 kernel/printk/printk.c   | 100 ++++++++++++++++++++++++++++++++-------
 kernel/printk/sysctl.c   |   2 +-
 5 files changed, 92 insertions(+), 21 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0
