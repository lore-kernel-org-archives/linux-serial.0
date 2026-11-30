Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048067;
	b=bV+ibL/Bi4gmXX22mqDzI6QGmYMmtANOUvN5XC1vp5LKTG+XdhrX+th1ma3lyIFbpED6
	 UjfTP+109xfP1fzY5WbC2HudufbQuyO9NHkvbiMQg1JnKwp9pzsVhDDP1a+ahyCJJF588
	 Lnt7L1m4JGIzW8eVMIlUUAcI4zuicLuA8pv/406/kw+aL1aSLlqHCUADiwl8MnmYqfx+C
	 EyTpV4K0YFNGPQgCqMDT2KAmIZZhB2ZnbrFRYZTBwWQVhamlgYmc9GzDLQVrOSEs7zq0a
	 tdPy50AFLsx9kCo5Un1QX5DdRTCeQFEPRIHeuXw3UhMooeCvsZYWSfAZmdLLyibF+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048067;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qNdLpmp2nr+qpBhB7SpvttU9c5RNZshIRyDGLNKNu7U=;
	b=ba1uo23UaslcuXDkkkm/FS5Yvk+oZrXw8S6tnhQaimpp5D+9GXaDILqEMX7BAhIB07qE
	 PCR5VPEH+PvS44pegGhkN5jG5mxB/SJWPRvx4ED0WUCm0bGlJ4/QaJGaY5KcO/KXNFYns
	 NNVxgWXFSHWFwZO0nZ2oSvhtZtSnDEIieqNYCpxjZHOUTg8ZjyZ5OljyVkLC+xtuK3GRK
	 CGgo3dFWlUMo1s9R7enXsj15H6J99iPhh0W51M8aF43vgHLmEwv3tSBZGz1VSW8kTeeIC
	 0VtnyCrrFOgoQwAPj41NA6VcESudzHPBfZyhazZdFPF1H9HfeCQLFqd4Kjx/mhdu4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99B4A606A31C;
	Mon, 30 Nov 2026 14:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B4A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=qNdLpmp2nr
	+qpBhB7SpvttU9c5RNZshIRyDGLNKNu7U=; b=401qPmHGC8bh/MORa22wS71XBf
	izSl7VgHo429BS9nLjqrZ1A1X3wtWy8h90/nI9P51bD66AREMNSyY4SeTuOjEpRB
	7oiieNjW+UbUK4g8aIYWXXABTGjnJVF/RaZ1TU0o/HkZXe6CjLPAekHRLzAmxx3W
	e/PrG9JQhDEOWzzJg=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.31])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBGawG1hA1rNrFpAg--.52972S2;
	Mon, 30 Nov 2026 22:14:14 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH] tty: port: fix hangup of a reopened tty
Date: Mon, 30 Nov 2026 22:14:13 +0800
Message-Id: <20261130141413.10581-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkBGawG1hA1rNrFpAg--.52972S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CrW3uF1rZFyUGryrZw48Crg_yoW8trW5pa
	98JrW5tFWkJFnrCa13Ja13uFW5C3Z2va4xGrZrA3yUArn8uwn0kr1F9r909r1rCrs2yFyF
	yr45JFyUCFy3urJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVWxJr0_GcWlnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jr
	ylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xryl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxU42NtUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUND2sMP9rOpAAAsu

Drivers rely on tty_port_tty_vhangup() to synchronously hang up their
port before releasing port resources at deregistration (e.g. on physical
disconnect).

tty_vhangup() does nothing if the tty has already been hung up.  If the
tty is reopened while still being referenced by another process, the new
open may reactivate the port, but TTY_HUPPED is only cleared once the
open has completed.  A hangup request during that window is therefore
dropped and the port remains initialised while the driver tears down its
port data.

A blocking open then ends up calling into the driver (e.g. dtr_rts() or
carrier_raised()) with the port data already gone.

Make sure the port is shut down after tty_vhangup() also when the tty has
already been hung up.

This was found while analysing a NULL-pointer dereference in
pl2303_dtr_rts() on disconnect.

Fixes: b48820de8c1a ("tty: port: fix tty_port_tty_vhangup() race")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
 drivers/tty/tty_port.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 4ca4796d1309..756a43e0b323 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -438,10 +438,23 @@ void tty_port_tty_vhangup(struct tty_port *port)
 	tty = tty_port_tty_get(port);
 	mutex_unlock(&port->mutex);
 
-	if (tty) {
-		tty_vhangup(tty);
-		tty_kref_put(tty);
-	}
+	if (!tty)
+		return;
+
+	tty_vhangup(tty);
+
+	/*
+	 * tty_vhangup() does nothing if the tty has already been hung up.
+	 * A concurrent reopen may however have reactivated the port while
+	 * TTY_HUPPED was still set (it is only cleared once the open has
+	 * completed), so make sure the port is shut down here as well.
+	 */
+	tty_lock(tty);
+	if (tty_port_initialized(port))
+		tty_port_hangup(port);
+	tty_unlock(tty);
+
+	tty_kref_put(tty);
 }
 EXPORT_SYMBOL_GPL(tty_port_tty_vhangup);
 
-- 
2.34.1

