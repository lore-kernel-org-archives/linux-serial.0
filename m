Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708239;
	b=ZBZ+ZnCns0wplRACiXivHnEqPDaKJKWbUF489HDVgjFtrxI5YAuFTo9L5aZjSGpgqFPe
	 65ZPTSfcaLrkvZyqDYy70WdADEd38ABo9vCIeX+VEINgA3dYnmFRdAgCcrQoo2NF2dppf
	 Rm0/J/7RYcbt1appjcjXzuiDV+ymE4d28cMZGIQxYa6rllHmQwppYYrIBirBNsKTjAH8H
	 gXyxH4979ptYT9d3lXRTAkksKIQOg//n+KBj3kAZlk64O9yzC1hhCgQwXvw+f8g9WXRL4
	 8YUlI34/0JNNB0a6dHuuzpJxnYYG4KxNEl6SuqapVrvSWobjZFWy2InQBL1eQiK0NIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708239;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ZzoQYFnw4RKuNDusF3KtL9MBu9wFkLOl7S1Z7n+uDvc=;
	b=RoUtuGhwsxfC1vVcHYyqGpbn7BVBOMK1e5Mn/GxT7oivRn7zE/oFEWqNdpczSrKZKvMF
	 f5eHd1kvt2w7qBqLo+HL7yT3geNGlno3yUhmzzLHhNrT/VrTYGcz6eE+OfnoxBb2QQtkT
	 eNrsFACt/q9Lw/5jCwYXshSBU12ofw14tx673pQ+2FVqA949CW3aHouq7BADt34TvQWWl
	 KVYrgOUYf+MvwKqOtYgTtuEKf3pp/eb2RlgrDjdTdiX9TB/yRcVEP8YD8C3wZVevuwhZL
	 x4wkyF1dviYE2Lk28zYUVUtu5aXeoM8uiPaagMNsKE4QrHXIKBEijvug/AP1HetAPzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="M/BG94pG";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051FB606A31D;
	Tue,  8 Dec 2026 05:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=M/BG94pG
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701ad1a72;
	Tue, 8 Dec 2026 13:37:12 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] tty: goldfish: free the IRQ before unmapping the device 
 registers
Message-Id: <06DD93A7-EDD2-4A46-9C4A-A090AC4C78E5@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 13:37:01 +0800
Cc: linux-kernel@vger.kernel.org,
 Bruce Beare <bruce.j.beare@intel.com>,
 =?utf-8?Q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@google.com>,
 Jun Nakajima <jun.nakajima@intel.com>,
 Sheng Yang <sheng@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 linux-serial@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25427ecfb03a1kunm9c69097f14a474
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkIdVkpKGEweT04ZSktISFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=M/BG94pGupuRYXDTc6pzgI7K6/mkGtx+ESK9zb5r/V/IJ3S5z2ENWm1NBBfn6jxE+k9XRVLKu0mP92bEUhF3Ev4JYU5ZPUpuJgbzf2iXe5jo+UoswUksFCVu7mfZSp6EpACIxDyL/rSonLYT9SYHBf7XYafBafqiGDsvzRj3l2A=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=ZzoQYFnw4RKuNDusF3KtL9MBu9wFkLOl7S1Z7n+uDvc=;
	h=date:mime-version:subject:message-id:from;

goldfish_tty_remove() calls iounmap() on the register window and clears
qtty->base before free_irq() drops the shared interrupt.  The handler
reads qtty->base without any check, so an interrupt that arrives between
the two calls, or the handler invocation that free_irq() itself makes =
for
IRQF_SHARED actions when CONFIG_DEBUG_SHIRQ is enabled, runs with a
stale pointer.  On x86_64 the access ends up in bad_io_access() and
produces a kernel warning; on architectures without GENERIC_IOMAP it is
a NULL pointer dereference.  The warning seen when the driver is unbound
in a QEMU VM running 7.4-rc6 with CONFIG_DEBUG_SHIRQ=3Dy is included =
below
the --- line.

Disable the device interrupt and free the IRQ first, while the registers
are still mapped, and unmap them afterwards.  This is the same order the
probe error path already uses.

Fixes: 666b7793d4bf ("goldfish: tty driver")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_SHIRQ=3Dy) with the =
in-tree
goldfish_tty module and a stub platform device.  Unbinding the driver
gives the warning below in 3 of 3 boots of the unmodified driver; with
this patch applied, the same unbind produces no warning or KASAN report
(1 boot).

A reproducer is available privately on request.

[    6.482860] WARNING: lib/iomap.c:45 at ioread32+0x51/0x70, CPU#1: =
init.sh/87
[    6.483909] Modules linked in: goldfish pdev_stub(O)
[    6.484152] CPU: 1 UID: 0 PID: 87 Comm: init.sh Tainted: G           =
O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    6.484595] Tainted: [O]=3DOOT_MODULE
[    6.484764] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
 ...
[    6.489350] Call Trace:
[    6.489472]  <TASK>
[    6.489580]  goldfish_tty_interrupt+0x78/0xe0 [goldfish]
[    6.489834]  ? __pfx_goldfish_tty_interrupt+0x10/0x10 [goldfish]
[    6.490116]  ? mark_held_locks+0x49/0x80
[    6.490315]  ? rcu_is_watching+0x21/0x50
[    6.490508]  ? trace_irq_disable.constprop.0+0xdb/0x100
[    6.490760]  free_irq+0x350/0x4c0
[    6.490933]  goldfish_tty_remove+0xa3/0x110 [goldfish]
[    6.491229]  device_release_driver_internal+0x220/0x2f0
[    6.491492]  unbind_store+0xb1/0xc0
---
 drivers/tty/goldfish.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/goldfish.c b/drivers/tty/goldfish.c
index fa723a4ba7b3..cbbb75e244cf 100644
--- a/drivers/tty/goldfish.c
+++ b/drivers/tty/goldfish.c
@@ -419,9 +419,11 @@ static void goldfish_tty_remove(struct =
platform_device *pdev)
=20
 	unregister_console(&qtty->console);
 	tty_unregister_device(goldfish_tty_driver, qtty->console.index);
+	gf_iowrite32(GOLDFISH_TTY_CMD_INT_DISABLE,
+		     qtty->base + GOLDFISH_TTY_REG_CMD);
+	free_irq(qtty->irq, qtty);
 	iounmap(qtty->base);
 	qtty->base =3D NULL;
-	free_irq(qtty->irq, qtty);
 	tty_port_destroy(&qtty->port);
 	goldfish_tty_current_line_count--;
 	if (goldfish_tty_current_line_count =3D=3D 0)
--=20
2.43.0

