Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168385;
	b=N2gsPbQs4NgdHdzeNJtoPczTnjhNFrjTS1js6ntA1wCTqxapHhr4/uSwELWttXNMqT7S
	 rOSS3InuBtTeN5KH0+ineEVNBBdE2un7WQgkeb5TIl4vpO7QTgoUfbXsnt4rJ7rkxu3PK
	 s4IzyMcIFd7rCncSYj5/d3ga2Xp8onUiM35p/KyY+m8qmtmSGUd4WZeu9RuCmY6Ml6L2P
	 /thmUuiJQLJdalaEhQEEfmeEsKhUmezOpRiw12555/8W3W3WZSloOwavGcd8/rFRz055k
	 gtelY28pHv/xrlsSkctNOZfeeITKGukjK8M/OWluQ4xwtnjBnjLIxo+yokBs7LRjGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
	b=xUVF6tECLV11yjzKHG27ttstQcrGPn97gAQDT5crOr0J/JEPbh+hKaZbMafn1qn9oaxV
	 nMMLEi5x30ZcRbJbhwj5oyTwjKxb0tpBpwTxZQoxcPhb49g9zgerdyjSj5Jl9shPyIQSX
	 h+zq1Gq+R7vMWYry/IpE7Hj62NfA/BalwCojyYFQfOTbZmYJmbnEOJSl9XisFdOl39+C+
	 r4I0d77+TJNquL3p+IzhlZ389Tc6kHV9hqlkjr3MqgU1FN40+Jv4y2Z8N10It7q3pKQ+k
	 OB5D/I4dqd/vI+2GRMR873ufsejT6XyYnSS9GjSr3cMjdnY8X3kcNTWPs9D1PJIGykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0zMRoFD;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FF2606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0zMRoFD
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so18805115ad.0
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 05:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168383; x=1797773183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=O0zMRoFDndWlgblVeZEy7ybx5RAI2WYDt2jR4hYiv02b8pxOkVJHy+lBoBy4XziFuN
         9omkoVebhgOSB1K+hJS8J3MnfWSHH84AAVkIed9f7xAKQMNzQu/sOok+5TajP1VVmb4J
         xK2LP4rVpL7V3OtIcVsCVgv0ro1jSa3SGz0o/M3zVapzDxFKzbFJSlS27mG+a1l8v/J0
         G9OiGXoJJlDgP042sj/84Yrae8pps8FJj7/ab7FN4QrI0SqKU1vWlDwY3476apHD3FD/
         2H7FsOMkdKyvdV7GNF14OjP+fA8yR5XxOFDJNs0N75aO/S3IWIczku9+lmVJLxptnL46
         OEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168383; x=1797773183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2eEIGcxwr4dGrmlBpINTr2TYAy6PqQ0cGVFQsc+9+A=;
        b=qAJNw5OBKdQo3Sg1rc78eWw4F9G0y+v6CZv/YUyGsIH9LnhZXCSWsaBHVVIZ72hFjx
         LxeP414i99uEwtGrDbH8r/0bBFXTYovYGSVUWFqCRWQfvJdV+ZOcbExd1pcFdg43oRES
         3sdFqobP85cQvdK1n8amVMYQ7BhaOFMMEbNLZ9onHyAk0r5Kv3ynnNIJIl9rHDiq+cuF
         CIA29r3aa00uEhcrvJl0uopTU14vemPSCLa/epp2ue2qfK+l2uPPQr6QUXjEEWGcQxGt
         MkhnfbEr/zzkAt8eBbYvefb5p4ZvK80256no7kajq2NjgoTXa6xFJtW5CqvmV3RZpmr4
         fKxA==
X-Forwarded-Encrypted: i=1; AL+hErFeeXIWbpXUpQWgaO/i8qReq1/fHHuPbLLp2F435DUkjO9hkAH/KdadTlyrqjipvIj8FK6hSo/3XkCsJVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tPgHqvgu7XAU5L+drGwJ2Asq/vigFpoH0/I2xgtOqrLKuhtxW
	1phArtmHfzX/6ijeqfNAyF1SR6tF5sWtS2dQTaw/4DL7gSEa0VcD4jdz
X-Gm-Gg: AZFdTZfpfM5BAoYbqQmd8Np+UgwJPZDqHT4QLnwLdj7TYUmH+10FqW1CezsdmkjGhPm
	1LRlKpWc9j8lSS14NPuR6nycVIkDD4C/OVr5locGnCIDIf8qf2gQRw/XwSyztD89b+fafdrrNvL
	uMnGbDizGOWUvkXWmtGFYAriJOxmnE66P/krEb5ludaPH/6+zbWd+z8us505760l0nX5LL+e3po
	L+9+qpB1d9leZ8Fg8Fr+q567IJGidk8seqUVQ4fdRMZnaBNCuGqcUT7FznEQqwU0EJ7c0G2nmEp
	fH5v1CljRmT+Nwn+el0TiL50sqIoK3tQXPtZ2tkdgjTD7ferJuLyyPTHFayXyjIYusOo9QwI2aM
	N0mDN4OM5LwOxVst40SWkUALRX6gS/RYHvG8eRSe7hTRI9vdQ+8MZJCnxeR76Mx+GQVGC3R/5FZ
	s+jDw643OclUQ+Pm/m5KDzXdGy+fiPS6gFgTFXvwbfHReEJQmJGUib3nJ49AjIdRDDRaqBGJFBC
	Hgsu3NIBcP0Z7pECnGAXUiFoQJkN3QxjbxRSc58TAEZrpBcpZTd2r+1wPuGN0peJhyQOrP6Phks
	fTGhIXx9ABRKThuI/f6I9JmxIvdY9NI3mcfVa3dbKgAVTFGRGoAupp5k/Pu+tyoqTinQHGmzAl/
	Q90jCiVFQrhKfMTG4LuM=
X-Received: by 2002:a05:6a20:c903:b0:41a:badd:19bc with SMTP id adf61e73a8af0-42341422d18mr2847436637.40.1797168383439;
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:23 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2 0/3] irqchip/serial: Prepare PIC32 UART for threaded IRQs
Date: Sun, 13 Dec 2026 21:26:02 +0800
Message-ID: <20261213132605.233568-1-shanshanzhang711@gmail.com>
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

The PIC32 UART registers its RX and TX handlers with IRQF_NO_THREAD.
Their handlers take struct uart_port's spinlock_t, which is a sleeping
lock on PREEMPT_RT.  The first version only removed IRQF_NO_THREAD so
PREEMPT_RT could force-thread the handlers.

Review pointed out that this change alone is incomplete.  PIC32 UART
interrupts are persistent level interrupts handled by the EVIC, so a
threaded handler needs IRQCHIP_EOI_THREADED; the RX close path can
otherwise deadlock in pic32_uart_stop_rx(); and shutdown can disable the
UART clock while an IRQ handler is still active.

Split the fix into three parts:

1. Set IRQCHIP_EOI_THREADED for EVIC level interrupts so a threaded
   handler completes before the level interrupt is acked and unmasked.

2. Free the UART IRQs before clk_disable_unprepare() so free_irq()
   synchronizes outstanding handlers while the peripheral clock is still
   enabled.

3. Remove IRQF_NO_THREAD from the RX and TX handlers and use
   disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for the
   RX thread while holding the port lock.

The fault interrupt remains non-threaded because its handler is a no-op.
On non-RT kernels, behavior changes only when forced threading is
requested.

Link: https://lore.kernel.org/all/20261213070643.144455-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
---
 drivers/irqchip/irq-pic32-evic.c |  3 ++-
 drivers/tty/serial/pic32_uart.c  | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)
-- 
2.43.0
