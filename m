Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941352;
	b=gG3hBOOxVUBxzrrLhEJPBQfdfTLzVh+/11A4bQqgPxHPbQd3XdYHpuBz75HaPHLVEsyY
	 PyvcQcM5VcnN5rnyneXAHq1Q64EeOXq0gCh588bRFIvoiMKIM8MJGFfz6ZnwoIJhgnDM3
	 F9MWEr4ySuL/7V/q1tLV0rueJhwpsZHHEu42Y9thpq5h6Jn2P2UreLjbTFXT4Paewxsc+
	 AMOWwjE56gKfOVqIZ100XKl8Af91MiSTmvXsfXc33wTzaacAt5DJr8Ho13rzNvLz+CZWE
	 f8lsApSktbUekrBt5w6F3j7mmP35pH6dC8d0f5iIjpnT4EiC5cDjmJ9nrj9XjwO8Ibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941352;
	h=DMARC-Filter:DKIM-Signature:To:Received:From:Date:Message-Id:
	 Mime-Version:X-Mailer:Content-Transfer-Encoding:Subject:
	 X-Lms-Return-Path:Cc:X-Original-From:Content-Type;
	bh=rgnmXNh3jOPNANpWrYoZKdrAAivEZqHCMXAuHz2gfv0=;
	b=bbMYLu99K+qV1MOiVWLlaQBE0pm8FfZ7NMgxlW+GOSt9omuhuMtDL8UpOH8pOvKt6k4v
	 ntvWDYI4AJYFYVvaK+d+lD/sQbglvI0q1zF7PDCWXXxZ0rg2ewqdu00/rP76u6J+yjY2P
	 W8lB02jcQlnt9YNuEyxfLngcHCfzI/8W7dCxyDgsVPqvJWMK5e4ETqn5EYFlYNmKHn7Iq
	 HzNZckP5JwkmhoE+C8R66PDblyjosfDqR9bbYq09a2kfzzqBAHMQBL/MkpbRbQQpwbc/l
	 R7dPn+auRXKCruhIJbdWsgfDF9TIZUwGP7zytBQkw8TYB+jy1fHPlwFbC6LXkoRK6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=jGahjO7h;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7EB606A333
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 12:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=jGahjO7h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797941345; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rgnmXNh3jOPNANpWrYoZKdrAAivEZqHCMXAuHz2gfv0=;
 b=jGahjO7hbAimTxarj+V64m00m70HreKklfqnGqgDV786pie0rGqVuMlTSl2hx8YjtyFM3g
 ZoUZ4ZvmDtDKLB9nuOaK6IyP/jPf3pqV5824wrIdu4gmsFRS2HA1fW0YivfrtnyTo9nfI7
 S0rNUGrOyS/1FBcV8yHr/qLCOH0TTixNQJrLUQrUl63a99QeO+HnnM/4myZFxPEB5vWKCu
 ldHvwp07+JYKOf1agi56SjgTIB9Hnrw3rh95KlC53/yUlieNBMOMsDZEe5wq4hvuyaBOgp
 +TBiMJ+fDWZDgj22JWIiYn7/wPicSuIBvuMcR6ewUDCTkKnRBiFkK4OPfhUOgA==
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, 
	"Jiri Slaby" <jirislaby@kernel.org>, 
	"Andy Shevchenko" <andriy.shevchenko@linux.intel.com>, 
	"John Ogness" <john.ogness@linutronix.de>, 
	=?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Petr Mladek" <pmladek@suse.com>, 
	"Crescent Hsieh" <crescentcy.hsieh@moxa.com>, 
	"Hugo Villeneuve" <hvilleneuve@dimonoff.com>, 
	<linux-kernel@vger.kernel.org>, <linux-serial@vger.kernel.org>
Received: from localhost.localdomain ([58.250.122.114]) by smtp.feishu.cn with ESMTPS; Tue, 22 Dec 2026 20:09:03 +0800
From: "yangyang.8776" <yangyang.8776@picoheart.com>
Date: Tue, 22 Dec 2026 20:08:39 +0800
Message-Id: <20261222120842.67051-1-yangyang.8776@picoheart.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: 7bit
Subject: [PATCH] serial: 8250: Clear and disable FIFO before clearing interrupts to avoid PSLVERR on reading empty RX FIFO
X-Lms-Return-Path: <lba+26b2a685f+986737+vger.kernel.org+yangyang.8776@picoheart.com>
Cc: <yang.yicong@picoheart.com>, <geshijian@picoheart.com>, 
	"yangyang.8776" <yangyang.8776@picoheart.com>
X-Original-From: "yangyang.8776" <yangyang.8776@picoheart.com>
Content-Type: text/plain; charset=UTF-8

In serial8250_do_startup(), serial8250_initialize() writes LCR.
For DW UART, when the UART is busy, LCR writes can be silently dropped.
dw8250_check_lcr() retries the LCR write up to 1000 times until the UART
becomes idle. This retry path calls dw8250_force_idle() ->
serial8250_clear_and_reinit_fifos(), which programs FCR to 0x81 and
enables the UART FIFO early.

The second serial8250_clear_interrupts() call within
serial8250_do_startup() then unconditionally reads RBR.
On DW UART with PSLVERR_RESP_EN=1, reading RBR while RX FIFO is empty
(LSR.DR = 0) triggers PSLVERR. This causes a RISC-V badaddr exception
and kernel panic.

Fix it by calling serial8250_clear_fifos() before clearing interrupts,
which disables the FIFO so empty RBR read will not trigger PSLVERR.

Fixes: aa05931abcfb ("serial: 8250: extract serial8250_clear_interrupts()")
Signed-off-by: yangyang.8776 <yangyang.8776@picoheart.com>
---
 drivers/tty/serial/8250/8250_port.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..df1097707adb 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2382,10 +2382,14 @@ int serial8250_do_startup(struct uart_port *port)
 	serial8250_initialize(port);
 
 	/*
+	 * Clear and disable FIFO before clearing interrupt registers.
+	 * This guarantees subsequent UART_RX reads happen with FIFO disabled,
+	 * preventing invalid read side-effects such as PSLVERR.
 	 * Clear the interrupt registers again for luck, and clear the
 	 * saved flags to avoid getting false values from polling
 	 * routines or the previous session.
 	 */
+	serial8250_clear_fifos(up);
 	serial8250_clear_interrupts(port);
 	up->lsr_saved_flags = 0;
 	up->msr_saved_flags = 0;
-- 
2.39.5 (Apple Git-154)
