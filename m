Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796784401;
	b=qy6d4YLgCgtZkTc7/0iZBc9tiFUscdSFyjN99OkFeg9KgJ8sCrzPk9ZP4TNU2D0xGVKU
	 Eo1ZeTPWdhXGD2EmFRUD8t2ubylfVPy6UAykzSNDL5ANwoxtDVGIaAikID6JbgyUlwKLF
	 DcLw0zKoS8wUWmXiwEft7rIiFdIEQiZ0MvDuNy43L+4nfWdpjDg/xqnG2Ayw4sl+hl463
	 ax2bqBnCLwPC/ppi/y8NPjK0gK1CIsV/i8Az8YhuhtSvfJqMA/N4d/Hd65irHLLitHwjf
	 bBXRXj+L3zDxO2mWbrnJWcSjwgqPefHYMavLFs99lM5Iv4DgF0LL+GRM6T4wN5ibfkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F4bQMK5hAF2O/d1vxDgQVch2WwLJbGuZYWc+NZtHIsY=;
	b=pE4akEc2lUBywuAA28f8sOlcXAcLc+VZXDmMeGffLRBhlakU7ySfq10TnWRkGZ5vfesC
	 Ixcd9pSj+Z/MPg1F/YeeLJjCu/m5FerFpOZCZ88PnR9T8/6S7e3uaAH4MYIqaFJ/5r3FG
	 hVRtnSdbK3i+BOiFRbPY1vEBEUCydpSQxftDYntKudVShvUaojgXEQyv3/6+EyHpcWGE+
	 y9FdmcD0K9A3f1SLSkxEoxGQVwEktOI+y5T2ZmXlwPxmmawTjb/s0PpUVoIY1mPmjATSB
	 MWpYA5FUQznIU17pyydq+ATUB/bjObEU7PYZa4TUPxRCQmeSZp7IPd4LggziRCW253Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+7hh7GI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038D1606A320;
	Wed,  9 Dec 2026 02:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+7hh7GI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796784400;
	b=ky3jvPHLIdsPSxr7aH4a1JfNA/UCovBTRG5E9GqrVKxFC2z1etMhgBiKcFj0IYB0EdSu
	 Kf44e8FTJcIIH+nYBvMDjWf5K3S526AULXjPwA1V44Ah/V6QdXA248Vq1IXa61ioQZWa/
	 CoI//uqercTj7nA6EUHMnsM0rY5W8ePsfX5By7hfp4cDk37RRgplE1Gpx/kqDBrUnRjsh
	 ZEusPzsqxR3/+4+mWE05LQs+IAksyBapKKGMKqs7/wV7+JADOootGKSc0+YozzGg10QQW
	 2ZlZWkoovtw7RoirlGJ6RdHALtvxglhqZRSnv8fO7FTl/eSxfmOlEF6C22Uk9UhAexA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796784400;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F4bQMK5hAF2O/d1vxDgQVch2WwLJbGuZYWc+NZtHIsY=;
	b=oEJ2lZ16pH6Jek/sSmOwm96dwCN91TFnXK2TOMT7oX1eLc9LfD9lkmEivAdoFYGZ2SK5
	 ORD2TbTW09WbpOBSZiThfr+BahQfWx/Rt9h70UiX5RK7xjw+3Jkg6Yd93GnOHH+hWLctK
	 EStMSrPdhkC1NhwCCh2dDskunQPqpj9DQd9HmSbwf8ueB+wkgTl+Zv70tqnfwtcc+zgys
	 MDlOp10KkYmt8Sdw2E880/Uo8NyFI3ibA1ArEz2pVpEAhF6Sq4d7m0BIr/ez73ml6jRfy
	 0dWc0wW4keFO/s/HJKCvC+H+aGYXunLMY9lKCsfyVoyOXDO2tZusShiS37RkBnEQ7oQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07A751F0092B;
	Wed,  9 Dec 2026 02:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784400;
	bh=F4bQMK5hAF2O/d1vxDgQVch2WwLJbGuZYWc+NZtHIsY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=B+7hh7GIFvT2KPdGOrFGfVWSZsefGEzoGZ/4KeeIsULWrpK4h5ZqnPN9ogH4kU+Ru
	 d+2L4/kb5mDL+4ReTvaVu1bWLMyfVU4qxaVl8dyu/9bPYeXxj5JVsO/uujWkrby5YV
	 qihxuxODq8jplSNhC8KpKz5Ot7z91T3c3W0waUK0Ejbdgy0j9GRxFpvr/Qm8YdRWxY
	 7zhcdjtbsw99xvc1QQ8jgNFcnehmDZbHLl4q+mIO4vz96kD12HEnYB7pS5Bvk3aY9U
	 XljnYq2lHpetMQDS8WI5hHpBBI1QgXhT3P0+qxBKhDpniL64y8u772fJ40zEnxdy+R
	 CDEk4uMhrLGxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53E08516C0;
	Wed,  9 Dec 2026 02:46:39 +0000 (UTC)
From: Anubhav Gupta via B4 Relay <devnull+anubhav.gupta.rubrik.com@kernel.org>
Date: Wed, 09 Dec 2026 02:46:39 +0000
Subject: [PATCH] serial: 8250: always disable IRQ during UART_BUG_TXEN
 startup test
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-fix-uart-bug-txen-race-v1-1-4a900343d70a@rubrik.com>
X-B4-Tracking: v=1; b=H4sIAA7BGGsC/yXMQQqDMBCF4avIrDtgpiKtV5EukjjR6SKVSVIE8
 e5NdfnBe/8OiVU4wdDsoPyVJJ9YYW4N+MXGmVGmaqCWekPtHYNsWKxmdGXGvHFEtZ7RuGeYQvc
 g8g7qeVWuyzM8vi6n4t7s878Gx/EDG/PXlHoAAAA=
X-Change-ID: 20261203-fix-uart-bug-txen-race-1b9fdf4822cb
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Peng Zhang <zhangpeng.00@bytedance.com>, stable@vger.kernel.org, 
 Anubhav Gupta <anubhav.gupta@rubrik.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796784399; l=4274;
 i=anubhav.gupta@rubrik.com; s=20261203; h=from:subject:message-id;
 bh=35ap8SwDvYKwhE0h34xa7pKHZjGIqGVmZ1th4hekwgk=;
 b=DXEev/XwTqMmHa23c6wAC7wjhoI9qZ6kiyOU/ofSmAtScjFxpgpDJWyua3pXM7C+VZlMpdXx4
 2pos0YJa/D/B9Sd72oWx+U7jTAjN4w2SVWpjiJI/tMXIZ1I6unfPlRg
X-Developer-Key: i=anubhav.gupta@rubrik.com; a=ed25519;
 pk=SrvaJv28vz+1w046msUeF6SgDLZ6dshk9u9HNx0hy6g=
X-Endpoint-Received: by B4 Relay for anubhav.gupta@rubrik.com/20261203 with
 auth_id=1730
X-Original-From: Anubhav Gupta <anubhav.gupta@rubrik.com>
Reply-To: anubhav.gupta@rubrik.com
Content-Transfer-Encoding: 7bit

From: Anubhav Gupta <anubhav.gupta@rubrik.com>

Commit 039d4926379b ("serial: 8250: Toggle IER bits on only after irq
has been set up") ensured port->irq is registered and enabled before
serial8250_do_startup() runs its hardware self-tests. Commit
24b98e8664e1 ("serial: 8250: always disable IRQ during THRE test")
subsequently added unconditional disable_irq(port->irq) / enable_irq()
around serial8250_THRE_test() because the live interrupt handler races
with the test's UART_IIR reads on SMP systems.

However, the second startup self-test immediately below it --
serial8250_iir_txen_test(), called from serial8250_initialize() --
toggles UART_IER_THRI and reads UART_IIR in the exact same way without
disabling port->irq:

	serial_port_out(port, UART_IER, UART_IER_THRI);
	lsr_temt = serial_port_in(port, UART_LSR) & UART_LSR_TEMT;
	iir_noint = serial_port_in(port, UART_IIR) & UART_IIR_NO_INT;
	serial_port_out(port, UART_IER, 0);

guard(uart_port_lock_irqsave)(port) only disables interrupts on the CPU
calling open(), while serial8250_default_handle_irq() on the IRQ-owning
CPU reads UART_IIR before acquiring port->lock:

	iir = serial_port_in(port, UART_IIR);
	return serial8250_handle_irq(port, iir);

When open() runs on a CPU other than the IRQ owner, enabling
UART_IER_THRI legitimately asserts THRE and fires port->irq. If the
IRQ-owning CPU executes its lockless serial_port_in(port, UART_IIR)
before the startup CPU reads UART_IIR, that read clears the pending
THRE interrupt in hardware (0xc2 -> 0xc1). The startup CPU then reads
UART_IIR_NO_INT (0xc1) with UART_LSR_TEMT (0x60) and falsely sets
up->bugs |= UART_BUG_TXEN for the remainder of the boot.

While spurious UART_BUG_THRE merely arms a backup timer, spurious
UART_BUG_TXEN is fatal on Supermicro X11DPT-B servers with an Aspeed
AST2500 eSPI virtual UART (ttyS1, 0x2f8, IRQ 3): writing THR before
UART_IIR is read (~1.04% of write-first bursts: 1,872 stalls across
300,000 Workaround-Mode bursts, 100% with internal IIR=0xc2 pending, vs.
0 / 150,000 stalls in normal read-first mode) leaves the edge-triggered
eSPI Virtual Wire stuck HIGH, permanently silencing IRQ 3 and blocking
PID 1 once the 4 KB console xmit buffer fills.

Empirical hardware verification on Supermicro X11DPT-B / AST2500:
  - Startup probe (different CPU, IRQ 3 enabled): 146 / 10,000 (1.46%)
  - Startup probe (same CPU as IRQ 3):              0 / 10,000 (0.000%)
  - Startup probe (with IRQ 3 disabled):            0 / 30,000 (0.000%)
  - Full OS reboots (unpatched, bugs=0x0):          0 /  6,026 hangs
  - Full OS reboots (bugs=0x2, natural + forced):  79 /    136 hangs
  - Full OS reboots (patched, warm + cold soak):    0 / 10,118 hangs
    and 0 / 10,118 false UART_BUG_TXEN flags (7,107 warm + 3,011 cold).

Disable port->irq around the scoped_guard(uart_port_lock_irqsave, port)
block in serial8250_initialize(), matching serial8250_THRE_test() in
sleepable open() context.

Fixes: 039d4926379b ("serial: 8250: Toggle IER bits on only after irq has been set up")
Cc: stable@vger.kernel.org
Signed-off-by: Anubhav Gupta <anubhav.gupta@rubrik.com>
---
 drivers/tty/serial/8250/8250_port.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c0..7a5b5fd92a 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2319,11 +2319,18 @@ static void serial8250_iir_txen_test(struct uart_port *port)
 
 static void serial8250_initialize(struct uart_port *port)
 {
-	guard(uart_port_lock_irqsave)(port);
-	serial_port_out(port, UART_LCR, UART_LCR_WLEN8);
+	if (port->irq)
+		disable_irq(port->irq);
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		serial_port_out(port, UART_LCR, UART_LCR_WLEN8);
+
+		serial8250_init_mctrl(port);
+		serial8250_iir_txen_test(port);
+	}
 
-	serial8250_init_mctrl(port);
-	serial8250_iir_txen_test(port);
+	if (port->irq)
+		enable_irq(port->irq);
 }
 
 int serial8250_do_startup(struct uart_port *port)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-uart-bug-txen-race-1b9fdf4822cb

Best regards,
--  
Anubhav Gupta <anubhav.gupta@rubrik.com>


