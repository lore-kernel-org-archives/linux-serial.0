Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938599;
	b=FL7/NGunW75YqacEW8VCnabesfwwPXa6bUYSzojzY9HDBQhw5qw4B78dRm2kUZAlfZHY
	 F1+DesLz7uJLPhiXBrXCduJ+8FpbCoWPCzNP2Q/IFbqfrezOew4vFRWjnqBKxjILpNAXm
	 WPI/enc97Twxd+bHZqufOWc5iFpsTuhUPjnemSQHJAFo7B7ym2KwWd3wC/eAh4CMmNlTS
	 9PB9OpTkW9fX+2bWouWpqAuCVqBl+boIdqN4HytouhjIZo1zG76SJ0U2Qs9PmGdu5siFA
	 RIeozLqEu3UWwOHFMUOekL9Wgl/ZPtyYgHfemNq2Rtmonz3mGU4R9khixRQ4cLfBz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
	b=hlVdm3CV3/KEGyO5YYFTbThAgJEAaYgI5ZtZs8U1tPQ7wvqNoqLGElf07VH2uzjydE5R
	 AwVUadOQaTZiguRZUhXRhYOzCNkO9HnLTyMC7jH5I9vymLlMMRasqFjT1A3MNIxHK//eu
	 kitkxXv5T4wSgY7nL/m8aNjH56osy3Zur6TFYJzeRBOlmEkE5RT3EhOBRjqEdThjO8rOO
	 UDVytMDINM2D770XQS+G+KzlXEMnu4NLswjCS5U6f/s5JA4u3Ov5DQriP0/IxBVzAKhhe
	 oNWPS4s5hwMHpQVLU/KQkdsRe8fVwbjQww6NfWsie57BbGaxIXoq7h+NhSEe7n737SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJf4C0Aa;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAC1606A688
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 21:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAC1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJf4C0Aa
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ad5f20016so210501eaf.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 13:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938598; x=1797543398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=VJf4C0AaME6T+ttt5195a3L4u+POacBOXqeCx7xQan7AqoFeHQ8obsk3Vpa4c13tVW
         o4N43IPwKS6IvP9eEq6IvZGXVHYZ0k6iATRnhtu8Q6G4myZiugcos1NzeWf4STtWMwBW
         aM4JOqvNN2u+EVeesFgUc4Xkvkqa+sXySnMorruuB1XXN8DD/Wq2ngr/OU0/Sl6dCQhi
         kBNcrdSoP1BU98knud8GdKf8H8EahFHQZHoMcGofsmrSfMbtvvbdJOrqOYJ1QVZtjDih
         YwJXc/MjpUU585fFgY8cJnWSAUefLStmUKOwi+pBt5yh44LdujbARQxOGT812T111spZ
         Ngzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938598; x=1797543398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BP0L7EwPCRfUGLjaKpPMuYbDKdinw7xuyVUEBXYiQcY=;
        b=poc8BXWxUqNkzD/GxlOMoXYiuwKz7sm++xciiqAvBzWTAD/CS3OrjQPb8ImNhfLe30
         dGQZpiP72SDhBHY3owbWFkT2oILevdU62bo9bBIHYB3wsymvMn/4s+w2fl19e/RKDtsH
         udT++Djghclh3a1QQQQhHm8vJ04eIOFX7I1/FDfh30XaOWwGJDI58iQk6mhwU0Cmatws
         MwhZiZhf2UgQF5PQ08jyXEhr0hwcY/Q4wOVaLKxayvTbs66M5nmQVFga+tj5J8YfZdfT
         DOWwzlE39iZs8Y9CaWQRjMN/wNjOoLxsDfv+AFG/SnrBlj/g6Yd4SfoC5KarLh6mIvI6
         qK5Q==
X-Forwarded-Encrypted: i=1; AL+hErGDZkCNWj1w5Gcpyq0TIfOtnLH9HvZXM0DQAJt1vfP9y0Bxys2XhpdzyIYWYeU+LNLD3yukfHCMsawRQxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LIeHDZSV03CCKfvjZK1acis+S8FzMTpHlBdgzR79Byog2aNO/
	gxd55k7OvkASeYL0BKVF3GCYHpLNQN7azzH0jmpwmG5vIcDmdB5S4efT
X-Gm-Gg: AZFdTZenxhjrHE8th1VcOtZQjGGsq9ZO9piLxU96uJvAk9BJkmZFPW7z+mG7ULFjbHZ
	NrUG2lepO2F8CPMQbDJkIKgH6QCF9O3puzQn20bHel3uq12Vbppi61wxDpa4RWgWm2Ynk2H/gMa
	rWLbZ0sp8M1damykEBpnjzh/Vno2WJ2ER+pScBkUqosAa0CVXAaN5U3K8kJkRf/YMCVwnAPvPBw
	MNNQZStRL+H3pVC9n/dxKEvmXgB9Mx0+VLPHF4NhWxvqIFA0wKdmE67UpiqvBrjRaHVQ/bPc5GW
	u8RM6IML1XY48HobdTrrfD5T9hW79ulcmOyPWN3/3qEQfX1Xclx8CoDxAyfNBsdDQzfW2ZYRHYv
	6GHzp/wc4Lw2vRaRaBlW0RmdWVGVLgX0NZ+O4XTvkLObcX5hHd53aA71iMkyXqmn9YsvjjUly+M
	2TBKIQiSceO4e/Ymuz6JkqDv67+z/e/mvmXWdFFS0k6h6AHTlljAV3pOySzt+uNRAtzitCqa2ts
	a27rr6qweb6koVSOjsdGXReu+5pTJ405xEnvVEpZuqKfTkWb5qcrjSZxblUb1kXKt7KPGKncB6o
	r4o5DqvPqGcbyDtR0kuI6D6lTrYRER8PJo6pfDvlJvOeeFHMkkdG1X57McZBvjnHIfGz2L551V7
	cVUyhr0Wk7jMG6R6RxiPigkAw/afPWz4KP7oyTwyut48gL2RkicNhQBU6zMyO/CH0AcxQ8ACexx
	MyMO5ywQxjLl+Fy2AopnxCShz22TJUSzwDftxIbLzwSmekPmcMVBRYsL4ja8LBXfyRx1P+fKNWS
	Qw7
X-Received: by 2002:a05:6820:4de4:b0:71a:cf71:ead2 with SMTP id 006d021491bc7-71c4cf2ae98mr281118eaf.42.1796938598427;
        Thu, 10 Dec 2026 13:36:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d400549sm173286eaf.1.2026.12.10.13.36.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:36:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 14:36:27 -0700
Subject: [PATCH v16 4/8] serial: 8250_omap: quiesce DMA IRQ handling before
 shutdown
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-8250-dma-cancel-v1-v16-4-1c9fbfa68c5e@gmail.com>
References: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-cancel-v1-v16-0-1c9fbfa68c5e@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

disable_irq_nosync() masks the UART interrupt without waiting for a
running handler. That handler can have observed up->dma and continue
using it while shutdown releases the DMA channels and clears the pointer.
Synchronizing the IRQ later in serial core does not protect those accesses.

Publish the DMA shutdown gate under the port lock before the final RX
flush and interrupt masking. Have DMA IRQ handling check the same gate
under the lock, so a queued interrupt cannot restart receive processing
after the final flush.

Drain the UART IRQ outside the port lock before releasing DMA state.
The lock excludes competing RX processing during the flush, while
disable_irq() also waits for a handler that observed up->dma before
acquiring the lock.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 8f328246fac3..a05b5f6fae4f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -779,24 +779,24 @@ static void omap_8250_shutdown(struct uart_port *port)
 	guard(serial8250_rpm)(up);
 
 	flush_work(&priv->qos_work);
-	if (up->dma) {
-		guard(uart_port_lock_irq)(port);
-		omap_8250_rx_dma_flush(up);
-	}
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
-		if (up->dma)
+		if (up->dma) {
 			up->dma->shutting_down = true;
+			omap_8250_rx_dma_flush(up);
+		}
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
 
-	disable_irq_nosync(port->irq);
+	/* An in-flight handler may still be using up->dma. */
+	disable_irq(port->irq);
+
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	serial8250_release_dma(up);
 	up->dma = NULL;
@@ -1323,6 +1323,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

