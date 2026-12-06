Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542454;
	b=gIjwETT/DwJT9rMYg5UOaFOXQHEE6B3z0/YduYEJN8K0GAvUse8tyn1MHZ1z+HB7S3vX
	 r9x1TJih6EkuCW78ZLpth4Xhr84aVvrb5sdvniUhRhkDXuo37EKS6gyhczazK97u4G0cw
	 ocx/lkeTQ+dyzC7HU+9j5WKT/d5oAl0XiFI92HG8EhgeyOX5XwWk28/Ey0FAZDwOuTAGv
	 OUjl/Z1OnaM3hOIw5izN6kgbbhZ5T+o2Js8aabsWffVIA+C75XJ9Jy0tpwVdzSdaN2O/o
	 bc6Ho5bV8HWGznj1jCg193LHczIf7EEbLaDQY0zOigcUSijNVOUDWazZqoaL/ACxXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542454;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AB93HV01bWGHFS9LvBlIKjKWpIeOyDVtUW3BVkiFUOQ=;
	b=QPyeaEwqyqqmfMlwnlsdYvbxUzA2pEMa1KbBZZjGnt7QotzqhP5ChZHl1gQnR1UVWG0j
	 IU9/TilLlt5tbvvcXhTbxsH5pOmQCe1Fwj7bemWAeUBI3Li7+e74fAwu8nlptP70hTgfo
	 c/d2OahgXB5x79Nb+FcnLyPbLxM3cll3wZ+NwuqCMv0CK6dv98Fse/3bpsqLbRiRekVgy
	 3dC8Yxg9BLjftXoKqCNF/+8QUfRxTOIWHdAc8SeEk8FCZR5GubJzog2lOukqL3pLFKwdD
	 5s25yDYWa3uURHfpE9LZ33JQGoMv1+lWLoepEMtla0SjCG2dkgoV2Yxd0sQHdnkRI8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PQ8+qyh0;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855A5606A31F;
	Sun,  6 Dec 2026 07:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PQ8+qyh0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796542440; bh=AB93HV01bWGHFS9LvBlIKjKWpIeOyDVtUW3BVkiFUOQ=;
	h=From:To:Cc:Subject:Date;
	b=PQ8+qyh0S5/OM8sS/SueYAaZ34VaKlhfeSqOwOcGkoSA+aW2jPEXu76H+Z1yREDTp
	 UguYA8zHMM9dE4MCR/y3LMIVutCmmJn/eg+jAOnIFpaz4EHymB9DyRKilyGl1CdviR
	 7S9C0zZz48m9hU7b5oIgWr/bEGzmijw5zChGLTKI=
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 87298E10; Sun, 06 Dec 2026 15:33:50 +0800
X-QQ-mid: xmsmtpt1796542430tr1d81dpc
Message-ID: <tencent_E59F5D41E556C99EC4443B971E2734FFCA08@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uZCnHBytvXJczlP1f3z8XCUuPu1LRakGwNDiitmMIxCLAosOA+H
	 cPfxNXpTNC80kXudsK5VijyhwdoxVp/PZ3fAZfMvSPjIBdmVT/2sa7g5wh5KPfZ9YTZzTJcesbcC
	 sniVBg28D9ngcF32/nNgO3Dgl1Zwjmm5Ql6xWc1BmWVTvZfejUOduRs3TupIb/NkNzFFrzDL0AFf
	 Q74NQIH9cQTUzUKKrD7nNx80LQmdHUwB5EkOf7ckaTzjW7ADHExnvyE1NPqdUfTuox7Hucge66cK
	 rL+q3b8yzlq4rrzBe10XKrPq3laXahEdlsa9tEb0/cOopFqEahGd18JKh0N7mJeWXPwshI+zBGz3
	 zIVqhN1Ccf6UEphhDzsAiqz8gDHWHreOwTzI1P1Sa57VxTQmwpy0wThnY6yrtX3oyN8IZvr2ON+B
	 75ZMT1nygm6/RS6l88ZGUiX2MKOj3Y/93PGNKIWB+bK4a3DDe39vGSjmEN2yV6prL+/FtVnVwZBs
	 QCHAz/3wiyQ81kYx2d4d1LHhuKzdVZwWioX9GIluPdzq6BLuYmwTfWuE+EonIeQPB03T5PXoO4bT
	 ltyWVmC7ntOdPV7V5ZqZbtUVfagxGEgjyOz9xlkFw1sWziT9c2ZPf4Z0kgVkYzrhAOgUur6eO97c
	 BKckWZbke7MbkkVUSAXUq0L/dqmdEaraGnHDvZFUBbcNz2j9Y33BDblGNDiVtOlvJaxuwd9b3tX2
	 0e8qnmcm0ODxvFjrf7w61fLVq7K+4UL/Oox+vfNcjHSQwjd67E/z7F7MtUyf9/2s2//3RyOmTQMA
	 vbk380SUytTqQU4O47FoHqnLfRKBbwAPODzvmKrpfP7iwyIubT1SEdNedb8cDIvNHIICZTqObqbC
	 hguAIQ+gSazfyUwva86fOfDBKXu2phmr4GlyWG510aozfXFcExAj67Mu/l0+omTT93wfRPjrQJqB
	 3tgdEZsq465G/sTnD+jUf6TSUGhdku5V5dP9E+Gexg1mZAi8g2JVLI4sT9kDs0LuAu+MNIxJAoHh
	 eA3qNO7mG+Z5TZbJejGE1U6cyypE4=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Yingjie Wang <1075151112@qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] serial: 8250: Keep the nr_uarts parameter separate from the port count
Date: Sun,  6 Dec 2026 15:33:48 +0800
X-OQ-MSGID: <20261206073348.2790959-1-1075151112@qq.com>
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

nr_uarts is the nr_uarts module parameter, and since commit 9d86719f8769
("serial: 8250: Allow using ports higher than SERIAL_8250_RUNTIME_UARTS")
it is also the number of serial8250_ports[] entries that have been set
up: registering a port when none of them is free sets up the next entry
and increments nr_uarts.  The parameter is writable through sysfs, so a
write changes that count behind the driver's back.

A value above UART_NR makes the loops over the ports index past the end
of serial8250_ports[].  With KASAN, writing 33 to
/sys/module/8250/parameters/nr_uarts and unbinding the serial8250
platform device reports a global-out-of-bounds read in
serial8250_remove().  A smaller value makes serial8250_remove() skip
ports that are still registered, and the next registration that finds
no free entry sets up an entry that is in use again: after writing 1,
rebinding a PCI serial port in a QEMU guest made it take over ttyS1
from 8250_pnp, with an "ida_free called for id=1 which is not
allocated" warning.  A larger value lets a registration use an entry
that was never set up.

Keep the parameter in a variable of its own and only use it when the
initial ports are set up, where it is still clamped to UART_NR.
nr_uarts then only counts the entries that have been set up.
The parameter can still be written, but that no longer affects the
ports, and reading it returns the configured value instead of the
current number of entries, as it did before the commit above.

Signed-off-by: Yingjie Wang <1075151112@qq.com>
---
v2: keep the parameter writable and stop it from changing the port
count, instead of making it read-only (Greg).

Tested on tty-next db526cdf196e in x86_64 QEMU guests with KASAN, with
and without this patch:
 - writing 33 and unbinding serial8250: a global-out-of-bounds read in
   serial8250_remove() without the patch, no report with it.  The same
   after booting with 8250.nr_uarts=5, which still sets up five ports
   and reads back as 5, and with 8250.nr_uarts=100, which still gives
   32 ports and reads back as 32;
 - with pnpacpi=off, so that the legacy ports belong to serial8250,
   writing 1 and unbinding: without the patch ttyS1 stays a 16550A while
   ttyS0 is reset to PORT_UNKNOWN; with it, both are reset;
 - writing 1 and rebinding a QEMU pci-serial device: without the patch
   it takes over ttyS1 with the ida_free() warning, with it the device
   gets ttyS2 back;
 - 8250 built as a module and loaded with nr_uarts=6: six ports; writing
   33, unbinding and unloading give no report.

v1: https://lore.kernel.org/r/tencent_23BFCCE74C508AD599E72011EAE5E409C006@qq.com

 drivers/tty/serial/8250/8250.h          |  3 +++
 drivers/tty/serial/8250/8250_core.c     |  4 ++--
 drivers/tty/serial/8250/8250_platform.c | 14 +++++++++++---
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1989bc632c82 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -102,6 +102,9 @@ enum uart_port_type {
 /* Module parameters */
 #define UART_NR	CONFIG_SERIAL_8250_NR_UARTS
 
+extern unsigned int nr_uarts_param;
+
+/* Number of serial8250_ports[] entries that have been set up */
 extern unsigned int nr_uarts;
 
 #define SERIAL8250_PORT_FLAGS(_base, _irq, _flags)		\
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b9ce22948389..4c27bb5ffe08 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -527,7 +527,7 @@ static struct console univ8250_console = {
 
 static int __init univ8250_console_init(void)
 {
-	if (nr_uarts == 0)
+	if (nr_uarts_param == 0)
 		return -ENODEV;
 
 	serial8250_isa_init_ports();
@@ -560,7 +560,7 @@ int __init early_serial_setup(struct uart_port *port)
 {
 	struct uart_port *p;
 
-	if (port->line >= ARRAY_SIZE(serial8250_ports) || nr_uarts == 0)
+	if (port->line >= ARRAY_SIZE(serial8250_ports) || nr_uarts_param == 0)
 		return -ENODEV;
 
 	serial8250_isa_init_ports();
diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial/8250/8250_platform.c
index 1a41a4ac25f8..145765281676 100644
--- a/drivers/tty/serial/8250/8250_platform.c
+++ b/drivers/tty/serial/8250/8250_platform.c
@@ -34,7 +34,13 @@
  */
 static bool share_irqs = IS_ENABLED(CONFIG_SERIAL_8250_SHARE_IRQ);
 
-unsigned int nr_uarts = CONFIG_SERIAL_8250_RUNTIME_UARTS;
+/*
+ * nr_uarts_param is the nr_uarts module parameter.  It is only used when the
+ * initial ports are set up.  nr_uarts is the number of serial8250_ports[]
+ * entries that have been set up, which grows when more ports are registered.
+ */
+unsigned int nr_uarts_param = CONFIG_SERIAL_8250_RUNTIME_UARTS;
+unsigned int nr_uarts;
 
 #include <asm/serial.h>
 
@@ -62,8 +68,10 @@ static void __init __serial8250_isa_init_ports(void)
 {
 	int i;
 
+	nr_uarts = nr_uarts_param;
 	if (nr_uarts > UART_NR)
 		nr_uarts = UART_NR;
+	nr_uarts_param = nr_uarts;
 
 	/*
 	 * Set up initial ISA ports based on nr_uart module param, or else
@@ -290,7 +298,7 @@ static int __init serial8250_init(void)
 {
 	int ret;
 
-	if (nr_uarts == 0)
+	if (nr_uarts_param == 0)
 		return -ENODEV;
 
 	serial8250_isa_init_ports();
@@ -373,7 +381,7 @@ MODULE_DESCRIPTION("Generic 8250/16x50 serial platform driver");
 module_param_hw(share_irqs, bool, other, 0644);
 MODULE_PARM_DESC(share_irqs, "Share IRQs with other non-8250/16x50 devices (unsafe)");
 
-module_param(nr_uarts, uint, 0644);
+module_param_named(nr_uarts, nr_uarts_param, uint, 0644);
 MODULE_PARM_DESC(nr_uarts, "Maximum number of UARTs supported. (1-" __stringify(CONFIG_SERIAL_8250_NR_UARTS) ")");
 
 MODULE_ALIAS_CHARDEV_MAJOR(TTY_MAJOR);

base-commit: db526cdf196e184b39089ac5e7418d2bcf2e7868
-- 
2.43.0

