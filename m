Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036717;
	b=P8eZMwlkX8q5p4fvAtvCM0eeq51u6jhknMWigyQMcZoe9PQuQPbBRSQ8n9dGuoVxdhKH
	 u58dNM8udWdyFJyGdtgVbHjH6wysZtx8fG3DAhB9JQMcSUajtY8IPQJYdHVC9UMvSx4lb
	 3eRVlJvtQb1CnZ/zu7Uxmh2VXBDKfuSJmTT1JzZI3IYr3vFRg5QhvAg+cZFCtMKE5ELR6
	 hDAT3pjOSaWpUkLE09LE7sLLsxmsR2km6gXp8TwSdfmqtn1gB5q9KLGPBrjpqXyVkOZ+p
	 y4GjqSFCumcOFTn6J7W81RlGsLsU9kEVe9Kklyrftf72J9DU7+3xTaWayKkSbgVpXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036717;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tDLiKgo0i5WchE1UwUUN1+Bu2NXppPHAV9jClsLhY70=;
	b=GAZF2SmLqCdpB2LYPiCj6BV4tTQQCHRdytxzItXpm53zItInprOyP8eQlZt3a7nofAno
	 895CYr4brFtpPvIiSz1g4UOzMtSY1oZM3VA3ABXq9B+ZbzUYlZOAd7XJ+oUvbFvHNuSM+
	 FOfKFJBcsU4D3DkFSkpvlRbgWCz1H6Tc/3/n00K2zXGYniD4wivLRx5rlogb8zvIjKVn1
	 FRDypvo7dquOp2/ypFwHijUC+oz9snZvyIm2vRrdzpcMDHYSVLKK7YolMr91HvBpITAhT
	 hy55DLLkYpTmhdQ8/pOZsK7qXfsTiB7mWkecSna/iWnSShkdcrWYX2Fdxqz9UMPHDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70000606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 00:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70000606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b32daac9d7so9447677b3.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 16:51:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036715; x=1797641515;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tDLiKgo0i5WchE1UwUUN1+Bu2NXppPHAV9jClsLhY70=;
        b=rF7poQKMXH4z6febEf9LkDiDRIZPMIQOxwPqr6FYlmAJeRCrgzH3PTCT53g0Ttit3E
         sRPdCnq8vjiuLalzqy0k0yGszYkcBlV2oLKVFtW0hJ2e83luZpvBlKnKUVUfqZSTNyD+
         F80JFj9jGOf39FSMSDSgiPCK+D4agITIeBf9nUrNqIxLU2JxpIdkOozI8FI/uDFPOHQ/
         zhKDMxK/btBbNazAq1anxVzeTKPtxMaqoIFU9nGKiX2tRqQrgaPzcgGp+EOn7yQAvd6W
         6l620qlT/UPG0x4DD2oWwmYvuWtJC8iFBug0xc+A23wVxv9iIHeZywijvQknAnY+X+Pk
         znog==
X-Forwarded-Encrypted: i=1; AL+hErFkBrc+AUephytz+4oQlMczxCHBNL0x2w6Ms16+BDQun1f8keh0Q0EOunAc72p32MdGWT7MteHyGUc9xN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCWpyHmyg3jndTsfxseCSmVucmSpnSdIFK5nxj6rc9aty3IEWD
	sZCpHP1L4NFjctbQ/KiL7uE2wl7PGPjtiMd0uUDKeVYK7cI++IXhT9dKMWxkJ0DL
X-Gm-Gg: AZFdTZesFinyXM/S5G9RDASEOZojIAmn0TMzJYSzZckyqDOuskMBLD6Mhw6NsuMujnT
	zMrOmGtz5PESdK1T+1pqG7NeDKpioMAAx0yFy9gN3B88CrUaCIzB+n9AGG7i5d+8l2Bvf1+kJMT
	Bg4vtQqQlO7BGp4cpmM2QaBj3YL2jY6GQd7ROM+YgE0JGiv3sD9sqe3o4FhnLdqcGy2r1+JkBXx
	PMhAArerY5tdnrgp2VQ7PDwXM07sfdgypyU1IH5I27nE5LyiSKgsumdDhvE542bxwsr5zIzUyKp
	YVtwvxxjNpQ4AV4XrjEe+RNY8zHt7PIBcS3dzMGiiNKawVr112CVWQRrTkbiwOd/kSonwQbMOyE
	i8qR+rRqSjnBU58RiIGWnMA+8dRXf+vViOK/3dsGYNgehQGrCExDkCAFX6Ii2Eh/SUc9oPLao4d
	0TmvsxJHD9I61KHSAmGarIBFduA59KbPAdAnnB9xvp7gAy5QSBCw23IldO+IZw24KuZ6vwk0lXx
	ON0OAs3QsK2/ASNtJUxz6KShD5t60S1Jk0ITEWhOJpbNJWKURdRGsz6m6Pc8K+eI/x07nDFkcAq
	JYjCQET6TeqexsaXSICiTR/258DfXD0xc8TWU1FnbHjuF18SW6rK9m17UlOUczCmLZLTUs+1UCY
	r7o9x6f9CVY2nGmQXgLDlYBvPy+zeEd9fKWdvs5ptlXhHxtGHEZU3m0oqgerdFSGFXgm3sGREWt
	ZTdljDEfFZOU7I7drh/WO1Uh+TRf7bAYoKn/Yh3C/PBYe7dldaZIYkxtKq/94yFPuvaw==
X-Received: by 2002:a05:690c:e1f:b0:8b7:20d8:986b with SMTP id 00721157ae682-8b76f3db02dmr3484007b3.37.1797036715456;
        Fri, 11 Dec 2026 16:51:55 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb82eb7sm17849727b3.17.2026.12.11.16.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:51:54 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Fri, 11 Dec 2026 19:51:52 -0500
Subject: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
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
Message-Id: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBCF4avIrB0wYxTtVcSFTUadElQSlYJ49
 yZ1+cF7/wWBvXCAV3aB51OCrEuEyjMw87BMjGKjgQqqFSmFaT84bKgqcFudY4v77Blb0mOpa9s
 aU0J8b55H+f7LXf84HO8Pmz3l4L5/9XyNg3sAAAA=
X-Change-ID: 20261211-serial-8250-polled-thre-924f346d9cc3
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

serial8250_THRE_test() returns early for a port without an interrupt,
before it even looks at UPF_BUG_THRE, so a polled port whose UART does
not report THRE in the IIR never gets UART_BUG_THRE. serial8250_timeout()
then services it through the IIR alone: serial8250_handle_irq() sees no
interrupt pending and returns, and the transmitter is refilled only when
a receive or modem status interrupt happens to be pending.

The XScale UARTs of the Intel CE5300 behave this way. The CE4100 has the
same erratum and works around it with its own serial_in in
8250_ce4100.c, which is installed only for the ports that platform code
sets up.

Move the transmit step of serial8250_handle_irq_locked() into
serial8250_handle_thre(), and call it from serial8250_timeout() with the
LSR while THRI is enabled. A UART that reports THRE in the IIR has been
serviced by then, so this adds an LSR read per poll while transmitting.
The backup timer is no substitute: it would replace serial8250_timeout()
and so stop receive and modem status handling, and its check for queued
data would leave THRI set after the last character instead of stopping
the transmitter.

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Tested on a CE5300 whose XScale UARTs are polled (irq 0): a
microcontroller on one of them answers its commands at 460800 baud,
and without this change it receives nothing. Built with W=1.
---
 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_core.c | 12 ++++++++++--
 drivers/tty/serial/8250/8250_port.c | 20 ++++++++++++++------
 3 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..8ea829d7d270 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -185,6 +185,7 @@ void serial8250_fifo_wait_for_lsr_thre(struct uart_8250_port *up,
 				       unsigned int count);
 void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
 
+void serial8250_handle_thre(struct uart_8250_port *up, u16 lsr);
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..3bae3cce55f7 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -210,9 +210,17 @@ static void serial_unlink_irq_chain(struct uart_8250_port *up)
 static void serial8250_timeout(struct timer_list *t)
 {
 	struct uart_8250_port *up = timer_container_of(up, t, timer);
+	struct uart_port *port = &up->port;
+
+	port->handle_irq(port);
+
+	/* Polled ports skip serial8250_THRE_test(): check THRE in the LSR */
+	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->ier & UART_IER_THRI)
+			serial8250_handle_thre(up, serial_lsr_in(up));
+	}
 
-	up->port.handle_irq(&up->port);
-	mod_timer(&up->timer, jiffies + uart_poll_timeout(&up->port));
+	mod_timer(&up->timer, jiffies + uart_poll_timeout(port));
 }
 
 static void serial8250_backup_timeout(struct timer_list *t)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..1bd7ecf6aa4e 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1743,6 +1743,19 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_tx_chars);
 
+/* Refill the transmitter if @lsr has THRE and THRI is enabled; port locked */
+void serial8250_handle_thre(struct uart_8250_port *up, u16 lsr)
+{
+	if (!(lsr & UART_LSR_THRE) || !(up->ier & UART_IER_THRI))
+		return;
+
+	if (!up->dma || up->dma->tx_err)
+		serial8250_tx_chars(up);
+	else if (!up->dma->tx_running)
+		__stop_tx(up);
+}
+EXPORT_SYMBOL_GPL(serial8250_handle_thre);
+
 /* Caller holds uart port lock */
 unsigned int serial8250_modem_status(struct uart_8250_port *up)
 {
@@ -1842,12 +1855,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 			status = serial8250_rx_chars(up, status);
 	}
 	serial8250_modem_status(up);
-	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
-		if (!up->dma || up->dma->tx_err)
-			serial8250_tx_chars(up);
-		else if (!up->dma->tx_running)
-			__stop_tx(up);
-	}
+	serial8250_handle_thre(up, status);
 }
 EXPORT_SYMBOL_NS_GPL(serial8250_handle_irq_locked, "SERIAL_8250");
 

---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
change-id: 20261211-serial-8250-polled-thre-924f346d9cc3

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

