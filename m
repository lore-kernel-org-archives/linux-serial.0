Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452550;
	b=bS7xZaxuF6b8Smez3cATIMc0GRYdMYGRmBV8cyakVPBNgBmuVKULUc3Tqt52ulhucuJc
	 1430VMCq4N9TW25dVUzbXHADT+ieheCOB4QP/d1oPI6hoSQDJCxG01TMFUzUec0RNjQCB
	 lakiWJDb/6AtPkPWyXDypMmYWQCWpyF7SuglDJcBdCx1m1KygccLNgp+yVWL12ZcuqMeK
	 QDnQDY26ExlqIiaYRsgD6BGiU9+vmeQr/3NLQC4k5+5bbU4SUGtzdmq1XZ8EuSBS6WnCT
	 IMqDYopms0b/ny8QPsLGpo891u2Q4yT4uRbQ0SSfOReR74YpoJAI2RvVUWDHtfGkYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
	b=mkKP/KVtEG7RDwHgOU9mXOIhUkXzla+V6VSenQYzeUR0iDIOhacN8TBg6vn2aCkK8mL+
	 O2MXeBi/kVVoSAfeeRo03LVxHg0+WIrQ/fwqe9vQ0XvtN9ZGY8oX4IG/VXSCL9H3X9JmB
	 LtLxqEC2ecOJoeAymtezLgIfoUn0863Z1vmv8CJO85He3U6tkQjfW8exqjklQ4Tk4Zcgd
	 +7r7auGM31oX+XZ+gbwcxE5biZ8Dm+NpjMBMoAZXmjFYMXiSldE9ZNhUbb9uCsQ78HHuX
	 fet0jFzbHjAb2OEJf0E5JFwkfEE67Gx9nAb03yMu2JBC4VzfJOYtn3bhxMwzaVcDOFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbKn7m7P;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690E4606A693
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 06:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 690E4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbKn7m7P
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so10622c88.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 22:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452549; x=1797057349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
        b=xbKn7m7P37RQp+riPw7BBw9AUPJnjXcijmX02azEEGZvLEYkgGTbX1FYHHw9UT8DSz
         MSg9wuskNKq+WSoPEH1UNnky53zjRZRXCmgBrNbMrsLvonO2BNuo2rI/1JY1aDmx0UB0
         VMyppNJmIMR7pY+TrmPtjQg9F9NF9txcsJHfMw0RSnPTyDyXK5UK0hT4YFvQOKlPLknM
         4+NZYhZHb4NbfwkQ7aBnvdc5McFkS2skXJmsJV3cRAQVrC0FtJh+/pRJt8G8tW+nJP9l
         L7sb9qw+JMOfkkH3E/v402BS5rXMMk7/y6WysExm1NyIHQn8qW68o98rhiJNVDLOmnf/
         ZI6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452549; x=1797057349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qUgm3mLqogWOOXE6EFh4JUZ2Lpbw+wSILMCe/Sj0ek=;
        b=m0PFn8VsFYr6khn47SZ6vKxw0Ytm9LekFU02Ee9hODedlpz7QLQlvsM5kGBFsTtFpW
         z4OxzDbD8nbQGPhwDqA8CA4jQVmDaj7bG3/25l5GxLamQE1+lNCIc5Yjabi7vTKncU6l
         fKbFjorS9cl7QDR1UW8u+kNve0ZKnOUouXltvoYtJyEqqQA0QD1PUJte0cZyE7zqUCms
         V1EzEX/8lZj0TCZ5y1/SrRI0e+QnsJvCsEFxkvqGZXwSEuOg0mYjNpBAqDwBXSKYmeFO
         Ea7TrqJLXU7VlDoM7ljtlN9E4T3810BEPae/E4Zmgt/6IveY1+0ALk7HzlgEuzUXryN6
         Td5g==
X-Forwarded-Encrypted: i=1; AL+hErHa3k+yYUBNyKmBPaSDREuQsWs8263zMPdz1xIrwNyN+xFp45FEdXZ6bypfY8Bhfbc8PvEcfwGS9yi4crU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeK9/8uUqoWgeg19stZwmcMDIwoonFiskG2VcGHWNKCv3HZ+TQ
	zLFX7Izl+uLPkfzpZ+j7kXmcVGGyTZX3iZv2ZK2OefGBWB3XtB8TS6NR
X-Gm-Gg: AZFdTZelDeaDMvmh4q/rZmGtctEswwjJUdUx37NvQQ19ylrfnxCEFieMtVHCAQ1ZVON
	fUTYpGlGD84qJjHofpE1RHN0s9LmL53EFyPCsN+zCMnLivskZAtycQ7D6x8cP2bF/FUXKSCC/9P
	+xvzlgYQ+f13UN/o+SXbozi/9qbEACpbJAaTio9KGt1YzEoqIGasP8r5zuadeToE2Qkp10GmvPK
	ZuYFRMIXUEmjvXw88+1QJKSlX6+pb5Gq5vP0xAy+FY5YwrPUWltUg14gAQDSQ/qZ78htAQz95T6
	woF8YytGoYPd6GhLX95v/KL4QRhJfFNsmBDMfZOKnPXMpo7EoAcoEj7Vn62spK2BHRImiQQsLhN
	GcLHj1G6OXqGqZsDLOln44V/55CSTTZVSOqdWZdgBRm/87erXYcp1QM6rSxmAm0F86k9yJqAdht
	yMpkrexwDnFkQB56IBpwz6+0aGl1J5xc/TrxH419YQ0cEYzgUHzHX3AFw/CpyZouOvAE5r+hjt3
	W9NZi67JTVdSlIAsbP/KYsJ8d+vvbvi1BULUgKyRTY4+z/B9IRJCIM8GSOJMMOkeNACSJvNS0Wo
	aHRVvwU4b+5rZn2L+ddG4H3/lt89JbmHtj3xddJO3I6oxRvKbWvo/Xpj+GQEEztNB/A=
X-Received: by 2002:a05:7300:33a8:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-387521448d8mr4072244eec.24.1796452549507;
        Fri, 04 Dec 2026 22:35:49 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:49 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Richard Genoud <richard.genoud@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 3/4] tty: atmel_serial: take the port lock in console write
Date: Fri,  4 Dec 2026 22:35:35 -0800
Message-Id: <20261205063536.2519566-4-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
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

atmel_console_write() touches the PDC and USART TX control registers and
the tx_stopped flag without holding the port lock. atmel_stop_tx() and
atmel_start_tx() run under the lock. So the console can race with a
TCXONC ioctl or another path that stops the transmitter. The comment
that says interrupts are disabled on entry does not hold on PREEMPT_RT.
There legacy consoles are printed from a kthread, and con->write runs in
task context with interrupts enabled.

If atmel_stop_tx() runs while the console is between its PDC_TXTEN
snapshot and the TXTEN restore, the console re-enables a transmitter that
was just stopped and writes back a stale PDC_TXTEN value. The port ends up
in an inconsistent state and serial output can stall.

Take the port lock for the whole callback so the register accesses are
serialized against the other paths. Drop the stale comment. Follow the
pl011 pattern: skip the lock when a sysrq is being handled on the port,
since atmel_rx_chars() calls uart_handle_sysrq_char() under the port lock,
and use a trylock when an oops is in progress.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 39d4c922b596 ("atmel_serial: fix uart/console concurrent access")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.
    
    James Hilliard's serial port lock series (v14, 2026-12-04) changes other
    functions in atmel_serial.c, not atmel_console_write(). The two may need
    a rebase against each other.

 drivers/tty/serial/atmel_serial.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/atmel_serial.c b/drivers/tty/serial/atmel_serial.c
index c3880259e3bc..7446c956262a 100644
--- a/drivers/tty/serial/atmel_serial.c
+++ b/drivers/tty/serial/atmel_serial.c
@@ -2560,15 +2560,21 @@ static void atmel_console_putchar(struct uart_port *port, unsigned char ch)
 	atmel_uart_write_char(port, ch);
 }
 
-/*
- * Interrupts are disabled on entering
- */
 static void atmel_console_write(struct console *co, const char *s, u_int count)
 {
 	struct uart_port *port = &atmel_ports[co->index].uart;
 	struct atmel_uart_port *atmel_port = to_atmel_uart_port(port);
 	unsigned int status, imr;
 	unsigned int pdc_tx;
+	unsigned long flags;
+	int locked = 1;
+
+	if (port->sysrq)
+		locked = 0;
+	else if (oops_in_progress)
+		locked = uart_port_trylock_irqsave(port, &flags);
+	else
+		uart_port_lock_irqsave(port, &flags);
 
 	/*
 	 * First, save IMR and then disable interrupts
@@ -2601,6 +2607,9 @@ static void atmel_console_write(struct console *co, const char *s, u_int count)
 
 	/* set interrupts back the way they were */
 	atmel_uart_writel(port, ATMEL_US_IER, imr);
+
+	if (locked)
+		uart_port_unlock_irqrestore(port, flags);
 }
 
 /*
-- 
2.25.1

