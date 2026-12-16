Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414253;
	b=DB5eP9Cdbx/fA1KyLzPn66Y3E7UPmYZwy2H8TP9c9gEoizW87ks6VfVBJ+SuG/etsuZi
	 A+D3JvMCxnB/HQ7A/pmLEzPYhrQMV7YyPBZ+aDjsZgxWDS1Sa5jI4o/rmpBTEEnB2baT6
	 U73DqJKQ54S9eZyLeR2OhG4zgbZaNE71ynxyboMQi0c5yS0rXtrK30KKs0EzlgjiOnvVG
	 6Z3ETxCnNG9kfNqGqUeF8P/OGXFXVXrh+i7AS1mMLUlqr7EN2547IdshhsmS1MxLkJiYo
	 J0OdfWBMQTqIFozZh7F5/kMFMPEy3PfRfooxu4SRcnyf7NnNMXERPkSUVb3Nox2ovqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
	b=FkC6TdCljDBKppprY4pef4HGb+/tjz2SePwI6uyhh67IxsbTq8yVuTrtuHbzZ3vriQgl
	 33uyuGZ77H2aA3od93pKmzr3lzeOHfI2jRX8Tq0GQ4WLl2WY22qI25yLkuG3hWkMyV87w
	 8b/a9sNZuNHCL/9cntATk01+4RyepZ1zJZq5SpTn8WLiq1pu7PuqBgl3Z/26byNTtvP0D
	 pFKk6xiyjy/b8MXK5fKxa42cJBuxAuwshlhwoO4qnp/OH1Agbromk3MyrIYXd0xj3rM/g
	 BMvLhCKCp+Bka4VsDa9bmKUmWMx+yWdYsHQwUrPjrQ11FbpFfYh4lWBK2aNezzOe8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWWaxfLw;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B000606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B000606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWWaxfLw
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so824294b3a.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414252; x=1798019052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
        b=eWWaxfLwZSfwPI/n1RP8yzWDJLulxbt8U/TJMlKJZw6ZbqrVzwqeFnN5QjLFn+aUtz
         aia9ZPtWTlURxL6J+/bn4dj26GiBGKnzxsYCZDRTRByAGxu4Ix5uIdutv6lm/UzxhaQ3
         1G+8oZWp9jPgGGoKerU66WjFavqhhvwHUvoas2s4/A7o81W6BnCQSGkBoYc22vKl84sm
         o5tO5oXLWFGq/arJYCcOzIrNfGzYRxBWfgijjTKqlnkfIJd7ED50sGuonmpsztyYivUN
         NPyy9a+rhn26/QYCuKgPGhhBy4QjvQww242mZ2XuF6R0ko2XUqp67eZJqz6NcGp9whxP
         dicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414252; x=1798019052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ck/eiLHY5KjVFAvbOR84z47x+njaKDmUrAfCb1AAR28=;
        b=BoCHG2Xk8rMy3ilbRj+UhGuJTkBSoVFXwMwMQgMpSADTumgwry2zm/EkGCxzzjm3ei
         h3P1BeIxmRfUGRSMydktDAU7h8So7BJ8yyR4mEYXWEnnX8dFLm0oepZlmaeeIiAzE3kv
         6pqdj0jUSpFp53sx1uuKRZR43GrlGHyekbBL3TYElbvMW2m91lSmBpSQ7vpVXVvoOjEQ
         UHbxROQHzND/ht65mRC1tVBXBYaEdQM2LhmtWz2GYlw65TcLCdg2vqUmyeM34PTCmVlA
         1xNpOKvyKii5VJ5bDlBYWPezbVUce7hNAMgJmqh23rsSs78uIaatkqBCcoCxjZEeHmWU
         gM5A==
X-Forwarded-Encrypted: i=1; AL+hErEq6XmEVdX0AZK5Ysl31bpXAM2MJUfmvbEeBN5iSg8EeFI/qJuBzBPbMaLz9FNnLquamHlZ/63WazfL9Rc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF99pIJn4aKkWpy42+3O/uMjJpuBg4DXl6Eubo9WyDdvP+M6kTv
	e4hA0zbpRMEsAF89SvuzCMZbDiY1A6Q0SHG9PLt3+za7WdXK7wFhFhko
X-Gm-Gg: AZFdTZepCbJIGaDvLxoJxFvxq2mW2y/UDPn5ASB4B2K11L8ACYh/I6kA+EzNrMzRXmc
	qKUF42Wp3QS9IUIpT+Mn+EWVXA84GFtcgv+DktlCpD7BTRTPH3cUObVygEtYWOZF0DGQYn9akvi
	Z5pHawl4zyKjwebdYHk1Hdq5jqqZ6nbBDlXbcdgifWiHCHbNja1q7G16JeJouClBtZJdJK5nk94
	AJNPiQ+ibjDAO67ePSxqIlJ98bveBUvSx9OjIzkJN/s4+7m51XCT66ccaPSCCTmSIqVXH2YSHeH
	D9rW26OXDgoDTvJnlMS3nWrRkwTG+Q6gXVJir9ZxdYdtC/+mpt9xX4meV1u638rKwhlEp3Roj3+
	wIbZvVwj/dsZY+jhraC3dPy0nwvvVoleSjebJ0WLvTfusTZIXkEkP/CuWILGPtyvkDvQjtktQOX
	JIa5M9oHxoQYc71d/ZZHCJ6oFJqGwsKGzYnLg7G2pW2UiK3CCsDDLlKYI/FjkrqWMCLLfTNiza7
	TkrcJZzzv1bOVupTSOZe9sLBPq2kwb8OkWVbDkw3HyU6Q7jH90T3nm4SLKwFKcW32xlTSS32JEY
	4+lSCb82T0MRMmQFkLIDo4I6lYXp/7NcBNA8Wg7IglnUCa6M+F9ds56ZjsejlEQLaf34a+XFh3L
	LzlpMq5k=
X-Received: by 2002:a17:90b:4c86:b0:3b9:579d:40bc with SMTP id 98e67ed59e1d1-3b9579d4306mr346494a91.53.1797414251926;
        Wed, 16 Dec 2026 01:44:11 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.43.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:11 -0800 (PST)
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
Subject: [PATCH v3 0/3] irqchip/serial: Prepare PIC32 UART for threaded IRQs
Date: Wed, 16 Dec 2026 17:43:49 +0800
Message-ID: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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
otherwise deadlock in pic32_uart_stop_rx(); and shutdown can disable
the UART clock while an IRQ handler is still active.

Split the fix into three parts:

1. Set IRQCHIP_EOI_THREADED for EVIC level interrupts so a threaded
   handler completes before the level interrupt is acked and unmasked.

2. Free the UART IRQs before clk_disable_unprepare() so free_irq()
   synchronizes outstanding handlers while the peripheral clock is
   still enabled.

3. Remove IRQF_NO_THREAD from the RX and TX handlers and use
   disable_irq_nosync() in pic32_uart_stop_rx() to avoid waiting for
   the RX thread while holding the port lock.

The fault interrupt remains non-threaded because its handler is a
no-op.

This was found by static analysis; no runtime trace is available and
no PIC32 hardware was available for runtime testing.  The
irq-pic32-evic and pic32_uart objects were built with COMPILE_TEST=y
and CONFIG_PREEMPT_RT=y under W=1 without warnings, and
checkpatch.pl --strict is clean.

Changes in v2:
- Add the EVIC IRQCHIP_EOI_THREADED prerequisite (patch 1).
- Free IRQs before disabling the UART clock in shutdown (patch 2).
- Remove RX/TX IRQF_NO_THREAD and use disable_irq_nosync() in
  pic32_uart_stop_rx() (patch 3).

Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Link: https://lore.kernel.org/all/20261213132605.233568-1-shanshanzhang711@gmail.com/


ShanShanZhang (3):
  irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
  serial: pic32: Free IRQs before disabling clock
  serial: pic32: Allow RX and TX IRQ handlers to be threaded

 drivers/irqchip/irq-pic32-evic.c |  3 ++-
 drivers/tty/serial/pic32_uart.c  | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

-- 
2.43.0

