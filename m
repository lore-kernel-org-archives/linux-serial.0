Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168413;
	b=2LaYbok5HtYtmRm90RFhPaZVjEBHo3j5bBs5GVW1Op7XxdNa4KuuAmINRxy0oQH+nLKk
	 otkQzuXzkUH9klfyXgSoGOXM43K/62b2ux83XVUGWkY1vyK7r5tNnTaGm0NGO6fDtW2yk
	 CrAoSz57M0xNopA7bEDxtY+twnqGs57tZqbvmmLYe5TT4jPYHM27aGGNBp8uefyjNV0+I
	 DADcpcoeyKk7psd6bNbKESDScCKEL9jwjca8v/LsI8CiA2ZVAMOdjNqxyXdUW8cnCYrkv
	 kuaHuxsyZUJsB/rN/E5mKFmvb4QzndTCV4h0FRhnqCPAnTtiRVxHcWsHpZyoVybvqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
	b=CBJKxlrNpiDpikbRXZHB5m3Xza8kztU5yVP21j36a/f8AEI9/3lwyzawPE0TN+Hmln59
	 nQNY7F0pyFiCG66d8TY3YdA0jqO9P9QPoxKeQLQ/3oNSGQd6LB33yFIqzwIOUs13ArWsT
	 PrJnxFmDEwtKsdL8H04LNNqE4231dcTpIxE2AT8MfqdmaSMn9xIaGErUuM4znY4jwWC0q
	 t6Je7p0LJggWw/FpsrREkmmpwqfsWSd89pNkuEoRbJqd3t2e9t8sfhrccxIJnlfQFj9pK
	 Bbml1Y3wRuncXKRsMJd/AgUeApMZtsgPMOYaDR4evBKOv1kQ8WTNz8jLByKbeECLLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpdvQ4Vc;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0482606A31D
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EpdvQ4Vc
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso1233442a91.1
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 05:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168412; x=1797773212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=EpdvQ4VcPTfQQjVy3XqD0oUySa+TJZ1Sx9ih+dgMyZsV9jD2UZBcn4g7PKhLpcZzSO
         xSqyxUapBnBmTveV5GjbV2hBRzWZFqQ8T3gC3V1PGmfJlY4x7zJY4Lk16VLbzNZVFyzd
         ciWpEBIywsyF0ITZPuZqtgGW2yUOlFSRkmDZynZ5w5NAlpB4yvh1y+UA75+jPapmwMvx
         hatnE9dwf2ZjOxIT9bJSxxdftrsLEFz4gQOWrikTyIl0FkmF8dYKQoJP08Y6D1OcrIEm
         27smQJLJWsOJOgOSqGgKgENFu/dVMyKQ6p70lKrv0l8mGFcFCcZzJoVJEtF/NnbSFkUc
         3tcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168412; x=1797773212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukPtWEL20bvJEfGuf/J82uCyaBVKh+HZm1NwjKO1K2Y=;
        b=sS77lCXgwgtsM5hvinWebYe1Lyc4aKpHzu/ixuM6hT2GmTJtNaKKdA2B+bcDpOugCe
         MpMshyMt5I23dh4ZKN8dXcSrO1/ExzxBaPRNLrLSLwSMDpUkcDKNUPyKTY19mptgztht
         GLduhLN3QoTYv4nlie8n9TDegLEUJ7M8cePCJJHv777degeogesln3V/7U9eKR35/uRR
         1wc76UVYLlW3xqq29f0QiI4WcinuWEvnJgwPe6UL2aRtXAEI1fFB1ULPWSrNfJhPY5s6
         AsjwQIwd/xAdm6jHnlTv7V46r0Hd9rJ5oRXjkflCc5PAJcyD11LJcPjfn3Y667tb8YBR
         eBGA==
X-Forwarded-Encrypted: i=1; AL+hErEtQAIzyKyMXZjhMvqS+KFGhsXjMCWOgE6vROn/pE9YNVXzjxcq2Ohnx+78Tz+frWsYfNF5AjUnXbQ7zsM=@vger.kernel.org
X-Gm-Message-State: APuU4Z99vkr0AWNllj45QE5h6Gurj2hFNvrK8rBztL5sk45vVI4vAPyH
	jDrVIbB4v1UrW+S/+KWvqv0lhyoztuwP6JQ43O9Sb9+wyxhoDC6dEYmI
X-Gm-Gg: AZFdTZfbQ4HeN6ZfAcJLct7oHT2zkOezPnV6qm4EzZUyyS+1vS2bomwLIwAN7VT049a
	7+eojhFtyptomIrh2X336tp2m7jRSWeJJdUYbz8s3edPXuHMfbtzZepF6WsXCZOgfboidHYX8eU
	7/nKQ74ipOVUMvVR0/aU+QIJizCEl3Vq+Mtm3l+knj3wJ7XmMdeWdI0G2/iTNR9olAzGcxozAA4
	JzTTN649sU7UiFEqqb0X6b36pupDSKYUgItNIQ4k2Sa6hff1XsdH96uAVsj1RAi53hpLiqA6kUF
	7sFgTmySapO91HWn+ZJMeGw2NAXPudCYk9J9sjOywJozu7XM4KGakEcwhja4GYcy7MF4kI4LI30
	q7OjQWmBOFfckU/6XXG9GBwEW10WQ236t2RcrZOjrqrCLG0jhny0EXxvr4vcb435jnaSoAOsSap
	4TZ6dGVNBn9AFBoQZX+DCfuA5kMMW4uc8SUw2AyiRMRDMfrRCy7vxc0Z1fjh8kX9oPQDeKd558Z
	RL5RBO7sakOrVPt547/JblzNAeKB177/EaOkBAKHWw+LBf0mLG5IyqKxvVxNj98GYJhH7XCbyu4
	FN6hE5P0Y2so/T61AOG5PrQc/m+J5+/WjASo/j4KZdR9qR+Xk42NIVL5ZvhmvsdcBiNzi601dys
	XEJf+gSioI6jCZXrQ/LMa0D6UvOaw8ur189yXqmga
X-Received: by 2002:a05:6a20:94c7:b0:400:d0ef:1d3a with SMTP id adf61e73a8af0-423426f29famr2817899637.32.1797168412221;
        Sun, 13 Dec 2026 05:26:52 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:51 -0800 (PST)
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
Subject: [PATCH v2 2/3] serial: pic32: Free IRQs before disabling clock
Date: Sun, 13 Dec 2026 21:26:04 +0800
Message-ID: <5c1bdf0e0e00ba6ef1a651e307bb86ddaf529591.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com> <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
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

pic32_uart_shutdown() masks and disables the UART, then disables the
peripheral clock, and only afterwards calls free_irq().  free_irq()
synchronizes outstanding IRQ handlers, but by that time the port clock is
already disabled.  An already-running or newly queued RX/TX handler can
therefore access PIC32_UART_STA or PIC32_UART_TX without an enabled
peripheral clock.

Move all free_irq() calls before clk_disable_unprepare().  This ensures
that any outstanding handler has completed before the clock is turned
off.  Keep the existing fault/TX/RX freeing order.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/tty/serial/pic32_uart.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..b210224e1c14 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -581,7 +581,6 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	uart_port_lock_irqsave(port, &flags);
 	pic32_uart_dsbl_and_mask(port);
 	uart_port_unlock_irqrestore(port, flags);
-	clk_disable_unprepare(sport->clk);
 
 	/* free all 3 interrupts for this UART */
 	free_irq(sport->irq_fault, port);
@@ -590,6 +589,8 @@ static void pic32_uart_shutdown(struct uart_port *port)
 	kfree(sport->irq_tx_name);
 	free_irq(sport->irq_rx, port);
 	kfree(sport->irq_rx_name);
+
+	clk_disable_unprepare(sport->clk);
 }
 
 /* serial core request to change current uart setting */
-- 
2.43.0

