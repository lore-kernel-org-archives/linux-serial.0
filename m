Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414288;
	b=wEt3crEqQZnMDTdAt/mdvbLUxfX6dMfbxGXuh0oc3DbIEkTifsk9OPJA5+CV7Sm7s889
	 j8B2UIlKFORuVJdpTQB68B1ttWqU/OAxR8TuX6Yqjuygiy+1NL3JvSGgh+2aqq8szBjpN
	 VzCewBqsbPOsveAgjAzVY1UpTmvIf/5+uhrAF6oU2E23l7SMv6lTsuulapXgcanM3vvCo
	 SVoZqdHphfElgvaf6RHpC1A65P0jjrSXn2SDNAGL7t+SVRIXUhIzjhGNmA0ZsEbyqYldg
	 HkoyHRmTfHxvArSfctYx84LwP7Q8cDGcwjeOnNy0lTOW3SHLXf1jR/quk5apagjXtIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
	b=5YGcqS+lsaZXJXAHBUMo8eDjQNTmYxwggey8ACWEJgJIrnIoG0YE4n/VwKnFwznGqyPG
	 i8lrmLBnXHKtelg1h5SCMY7F2hFSRrz5pakcsFO21OjfatdJrcHXiLbA8xaS0GkE1SmsV
	 ik5ZJWGCLupisAsKYXUV31GckXAwqJp0awz3StV9R5cIc6tJXtUEFzgZRU974Ky++vACU
	 2R7j3SI72x5kD85wcTnHwqJEo7Q3mczctGmd2Pn7sv2TJH9mZT2wkfdN4pdIsHdkV+of3
	 GOaxC0p08sEeXilYL7ufbmBVe4yLIUdK1GCzm05hNyO7bjCrE2/KIPrqYia3TCT3c4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy8o3ay;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34CD606A68D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34CD606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJy8o3ay
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so9874545ad.2
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414287; x=1798019087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=xJy8o3aybOOWiO5ZmTVv6pz+XcNRuHhYFOCeT9JZ7eotTTVXilgh8/7LyuSKZgZ+IJ
         oEHerv7+VqsGAeTQTMQ8DY6WekhZzbnT+Ary9jz7K8L7/qHVYM4C2snWjgrkRcVqifVg
         153xurZkGijKZojHgggMQpspM7K9XOjfG/AO9KMsrWCQSE2D/AEdXuk4SMhQ1aqH8kst
         9h5QJLEiJkRQGf5F4FCrkktxW/7EJLPzV710G5FejOnEfYzWLF5PcUVhXD0ZpnyTXnny
         PfEs7pEhXjUMkdSEbmt1GCQ9RMIKxHxC7ZrInDtOu53APugoYXIaWbUcCNEX4yfvyf24
         6Fyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414287; x=1798019087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=640m0/bU5vhZOfSxsX9GErG5ZUenaEu4Vd7i96q3IYM=;
        b=2RcANPso5DWI0Z9ODIiyLEXgnzuq1Rg8J382ehcY//NDVXVMAyQSuS1vnm3xM3xp5F
         Xg/DNttuQ/jxoq4NDtTumBWEzWQV18Sr85vjUFAF3sRfMDrrzwQ/+sdz0KL/zUZ8exFt
         5pZwoR7HVmhaBCocKqvN9x2PZc/esJmE3XRQVL+lBb5TE4jJ1I1z71nUkVXK03g6q+6+
         uDWNZWSXJOIQHQb+WQGIM6J6YluA+z7XcMnr4LEy/onkpqso50t0sXonTRTJAwXZJhw3
         JYv7lebrJHffaXmoUNK/GLy5y58DKVz7lSu95APRotzSHaHzjdC7xhV9oJRyy4iL69k9
         Lu+Q==
X-Forwarded-Encrypted: i=1; AL+hErGBGOVkEeMkynr77TA0RKxT40J7hCR9i4xGWFIe9RpNB9VdXWvYzv1MVBr6L6tcM5z31UWlIyYOiDW8Cn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk9qtS8MFBlEfxpImBB6X6CtSCgnFPVPkLX1Kv+OWNADxektTa
	uyOA5SUoPE+lng38BPwN29xZ4a017FgqyDnkq9KulNGrolKG/w60TPTW
X-Gm-Gg: AZFdTZexoTK/uPKrhqNA7IJZmnXfGOmFuA3sgsr6ANcm2QhL0axor1HLKeayH0xx2qm
	mCn+gjcI1ugFJP4PU7hWyOKyoeUVySxRlT5Ns8Qt8jFFGjNF4Nq+7aRJ5aRdBUXSFA2hVlyI+MW
	ilcvHz6iRe1KCfMTjZ6b2C7mYaooqroZQGgPEz/wig6r0ZjmOnlR89Owvi3Q5pZpMh8Q2+DzcHQ
	3gHttjlU36A6xJIpn19AxfTV0vEetqV8A3Ty8HEXB8Kzc5MgCihLzBlQht5OkBxJndfbKD9AJlM
	+J5xD9k5kjMiqHItnNm6zAY1x5et0WTmcDzGNJCuS+LszlK+sFBmDqd++s54cvPzq/fOo8SbY9V
	gzLOD2fmkhy5zSNGjdTrkmpi72rLtFDVFkXn33b3HG+PmIq12rMpgvhcVRbN/TmaZLYwQiHnXtH
	s2YFXytJ2UiCWnHnGFvii4+s/tew12WWffW+Td8QHm9xjewhhQW4qNB3t1dn9fwHV+++AiXTTMu
	zrupCTT0AOsKTsop2ji8TWoaC08ZgOOQvsd4jcgYrjrK5Laaj82C516bOMjCNRJCjq1bS70sWwf
	F/h/70vSrflmXcZQE+X6ub8pIFgFm+p/oaRMxuFdzWykbDuEC4vb5/oaoBIQFw==
X-Received: by 2002:a17:902:ecc4:b0:2e9:5c55:c472 with SMTP id d9443c01a7336-2f51f2bf557mr18055405ad.42.1797414287006;
        Wed, 16 Dec 2026 01:44:47 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:46 -0800 (PST)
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
Subject: [PATCH v3 2/3] serial: pic32: Free IRQs before disabling clock
Date: Wed, 16 Dec 2026 17:43:51 +0800
Message-ID: <20261216094352.137749-3-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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
Changes in v2:
- Free the UART IRQs before clk_disable_unprepare() so free_irq()
  synchronizes outstanding handlers while the peripheral clock is
  still enabled (Sashiko).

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

