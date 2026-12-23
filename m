Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996752;
	b=LQ2AkLWe+s6se33vQn6x3X9JFbQComeJ4Pw5aqavW4vtN3x3vsY5Xk952DhmiJhIj9b4
	 34VFqTZC57y40iEZesLMypaLajjJHVtNRNW7T1yQIqSOOMyP4YUW4bplxlIFeujqHIqnW
	 BTKvbdD3lRqN3DfX9E5kSxVPoCgX1OI7LcK4vGRtjTt3FYNpZFbUVf9v/EyaelVF63sBX
	 0isUA4lWGm5LbLm7539HAYmkkWtp+ts8aJSH39dbsm78besOKbEtRDjD6/C/bDcBqa7NA
	 kFmV8gDQgzkykow22Jx/1Fcb5pyIOs83x2RduyLTZ55lHtxIdiLxJmlWwlYrC1dSCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VHUCVPmwqkAUPtQqaiT5udnChUp0GYbzS3owg8LjKVY=;
	b=OBJUVNJjRjN82zzqrJZPJ8VKqR29Kb5+YffTmtSrVnK45BheQboxO7BDuQEcIqhIt4vu
	 yeRzleZFFxOoxDeypClBqyBC9Yj6f5ZGR442wD1SiiKLmsJLtYWZppjqfEdbaR+UtdTgQ
	 bgwD13UqJSo/+LBNngJMOk1JyRINZH6FCKItVV0MCj+5tbE7BZ1zoK00d1Ueeo1JVpNmY
	 KpNWl3ChTbsKEc5KNT+wVjjDYY1tzey197c+blQ/BtaB2BoDlqn/348ZGGmDctjplayzn
	 TdmwXzf5HQUvmb+BUsyJph7dL5sjxSZw8IIKvJgJMk53pJrft7yHCv+a3UpITePwxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PN1uOaY2;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 836E3606DF03
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 836E3606DF03
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PN1uOaY2
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-734e9f2ab98so967886eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996750; x=1798601550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHUCVPmwqkAUPtQqaiT5udnChUp0GYbzS3owg8LjKVY=;
        b=PN1uOaY2VDctKquxAhAO+F8jPKKPHY81MzfHQk8bCc72XXO+0JXxez/kJDiuHImR2F
         uaXWaWSFcRr7TiwZCPt12f5/VPelRHQh4nNxCZp3VQTS8q5mZOPYvEPNSjWv9OhlpMqz
         d5P6JZRcacfpLnV4t6G68fxDN4ZqGri6CxcdYXJjgo2f10FGitAx72JwwvCIAazIhveG
         NX7ByglL74Slc6/Z3ZS4qoy0F+28HVJpwy9t6W8hczNWG7Y1GaNi8ZajeZCiFaZIx4G4
         EKUNwcqbtn7oUHycNGtBMqWwdLRhpB8hRWYVin+XgMwfVcoC/wj2Q/df/7pGXHOn/gn+
         YZ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996750; x=1798601550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VHUCVPmwqkAUPtQqaiT5udnChUp0GYbzS3owg8LjKVY=;
        b=UA36QRwQLm9kjAkV8kmKTRfZWBr5DTFi4c8QnzlaXE3VPN4NDQS1jvNV9cusIDJ7kE
         8ObtDJ7AITX3LHycV/rTJYCFO5gv1F8XLRKMc1AswRdcW03AlBXUMBOKvuQFsIRnAFZ3
         5eWF9yasrlkJHqAWXtRk+FGAMLOmzUXKdOqJQnOAOlSsDyqgmMXmg3DfdBltqIOBpR/0
         Ey2SRFaB96U1REIVuS34qh178cWN9ayO6EYjQVp0hR8hffdoNBqM78I7VfLj5OU2cyyL
         PWE2uIznSVsQm3jlK7OLTMnSLR10+Oid1dEw024tlbc9M0XxfVDiZLWu7uWtW4Hia2bC
         IfRQ==
X-Gm-Message-State: AB4q+uGrM4Hsv6AZ4INs4JBVsYHObYOq9DBgm5wpM1bZsFxdjPw15RwG
	a0e+hT9fxIXTt4D2mlGVgm+BiJ2SD0sfuOE8ravUvljuUcTeQlRNwR8iISZVxp6XhtY=
X-Gm-Gg: AZFdTZeQVp+zdFkHMx1LcSwLAcig85U2ufpJPxDClhX5R4lJxLu7QL8v1vw8UQVgamp
	4wybT3hv4hb/BhY995BVoTdrZXAPRhCCpM3YNsLoTvpTNxYP0NPHbHPIaLjdyeNpyc4L+BAM74G
	LL5abxjwbSV3fBtW3JN+xEyNppBxu6TRDzPhLPOQZb+DWqAl2hsYSbPMkFFKdGP9YiUSwkgXc52
	dI72N9DWLL0GksAHMZbLpzTUTAt5WYrqT01v1g5ADPzK5U/LBl1Sp/e/soaRTMzZNV6yL458HVr
	25+6+sa/zR9alnqUiAsZCLdPUHqy0t2wFy4PDSH74SVI+1GCeN1Jjh2FdR54WFDkGNMIR28V6S6
	URIeupFo4mg9pzC+zvJpm78BUWMzNvQ7NUNaFZ3y17J7/3vFozXSWWdA2oo0vCUB3jI/BfVZGdW
	nuynqdBt9HI8R6lOVu9wdZxJseppqC3LpHSrww5mBoXNrQXGEmzNbgPcYa9yQTQFruE2iQ1lEMm
	4wBWK336Ji6mpScU3DkDnmRBzDzFdw4ZvA2c2fEE4PwMTazzHs1xSw3VAlnLZLk5pN4rIK0LRXz
	kg1LF/NX+OspUnwKU+cDLksQ0Z5Gct/KPqv1h8azha9lc+R9E7oD6lQwWh+sY+ZoHRi19sZpJ7x
	jvgLevNnokck0y8bsUiVhtg15ga9MlHXZu3uKO0SOhKytPB1GJcpfDdKQB5fh5FvXDjDoGoGBeT
	KGg3xgzRM0tIas04zewqZhuX1CIEPiRiEmz31gnqO+UF9072bhAl7eB+HEXgjs7XQP+waMHesqO
	Qw=
X-Received: by 2002:a4a:e917:0:b0:71a:e7ba:8aef with SMTP id 006d021491bc7-73abcd62d69mr3042897eaf.13.1797996750081;
        Tue, 22 Dec 2026 19:32:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:01 -0700
Subject: [PATCH v19 19/26] serial: 8250: retire canceled RX DMA before
 reusing the receive buffer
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-19-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

The generic RX timeout path pauses a transfer, copies its data and
terminates it asynchronously. Clearing rx_running immediately lets a
new transfer reuse the buffer and cookie while the old callback can
still run, and a failed pause can expose an unstable residue.

Keep FIFO ownership separate from callback retirement so rx_terminating
holds the receive buffer until a worker runs dmaengine_synchronize()
while PIO drains intervening bursts. Check pause failures before
copying: accept DMA_COMPLETE on a racing completion, retry ambiguous
incomplete pauses from freezable delayed work up to one second while
filtering RX bits out of hardware IER via serial8250_out_IER(), and
fall back to synchronous termination and PIO if pause is unsupported
or termination fails. Skip generic RX flushing for variants that
install a custom rx_dma handler without a flush_rx_dma hook.

Make half-duplex RS-485 TX wait for RX retirement before changing
direction, initialize lsr_save_mask before registration, gate RX DMA
resubmission on the receive enable and perform a bounded final RX
drain on suspend or live reconfiguration.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Suggested-by: Raul E Rangel <rrangel@chromium.org>
Link: https://lore.kernel.org/r/20261109162135.906262-1-rrangel@chromium.org/
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h            |  71 +++++-
 drivers/tty/serial/8250/8250_bcm2835aux.c |   2 +-
 drivers/tty/serial/8250/8250_core.c       |   7 +-
 drivers/tty/serial/8250/8250_dma.c        | 394 ++++++++++++++++++++++++++----
 drivers/tty/serial/8250/8250_mxpcie.c     |   2 +-
 drivers/tty/serial/8250/8250_omap.c       |   2 +-
 drivers/tty/serial/8250/8250_port.c       |  74 ++++--
 7 files changed, 472 insertions(+), 80 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 2f32fa2f8d9f..ee60e44a4b55 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -35,9 +35,13 @@ enum uart_8250_tx_state {
 struct uart_8250_dma {
 	int (*tx_dma)(struct uart_8250_port *p);
 	int (*rx_dma)(struct uart_8250_port *p);
+	int (*flush_rx_dma)(struct uart_8250_port *p);
 	void (*prepare_tx_dma)(struct uart_8250_port *p);
 	void (*finish_tx_dma)(struct uart_8250_port *p);
 	void (*prepare_rx_dma)(struct uart_8250_port *p);
+	void (*finish_rx_dma)(struct uart_8250_port *p);
+	void (*rx_recovered)(struct uart_8250_port *p);
+	void (*rx_retired)(struct uart_8250_port *p);
 
 	/* Filter function */
 	dma_filter_fn		fn;
@@ -73,7 +77,13 @@ struct uart_8250_dma {
 
 	struct uart_8250_port	*port;
 	struct delayed_work	tx_flush_work;
+	struct delayed_work	rx_flush_work;
+	struct work_struct	rx_retire_work;
+	unsigned long		rx_pause_deadline;
+	unsigned long		rx_retry_delay;
+	u8			rx_ier_mask;
 	unsigned char		tx_err;
+	/* RX DMA may access the FIFO; independent of callback retirement. */
 	unsigned char		rx_running;
 	/* Protected by the UART port lock. */
 	enum uart_8250_tx_state	tx_state;
@@ -87,6 +97,13 @@ struct uart_8250_dma {
 	/* The variant's setter does not alias the DMA destination. */
 	bool			live_termios;
 	bool			shutting_down;
+	bool			rx_terminating;
+	/* Keep RX masked until the pending flush is retired. */
+	bool			rx_pause_pending;
+	bool			rx_clear_pending;
+	bool			rx_tx_pending;
+	bool			divisor_pending;
+	bool			rx_err;
 };
 
 /* Suspend and live port reconfiguration retain the receiving tty. */
@@ -191,6 +208,30 @@ static inline void serial_out(struct uart_8250_port *up, int offset, int value)
 	up->port.serial_out(&up->port, offset, value);
 }
 
+static inline bool serial8250_rx_dma_running(struct uart_8250_port *up)
+{
+	return up->dma && up->dma->rx_running;
+}
+
+static inline bool serial8250_rx_dma_recovering(struct uart_8250_port *up)
+{
+	return up->dma &&
+	       (up->dma->rx_pause_pending ||
+		((up->dma->rx_err || up->dma->rx_running) && up->dma->rx_terminating));
+}
+
+/* Keep the desired enables in up->ier while RX DMA recovery masks hardware. */
+static inline void serial8250_out_IER(struct uart_8250_port *up, u8 ier)
+{
+	lockdep_assert_held_once(&up->port.lock);
+
+	if (up->dma && up->dma->shutting_down)
+		ier = 0;
+	else if (serial8250_rx_dma_recovering(up))
+		ier &= ~(UART_IER_RDI | UART_IER_RLSI | UART_IER_RTOIE | up->dma->rx_ier_mask);
+	serial_out(up, UART_IER, ier);
+}
+
 /**
  *	serial_lsr_in - Read LSR register and preserve flags across reads
  *	@up:	uart 8250 port
@@ -261,6 +302,7 @@ static inline bool serial8250_rx_blocked(struct uart_8250_port *up)
 {
 	return serial8250_rx_masked(up) ||
 	       (up->dma && up->dma->shutting_down) ||
+	       serial8250_rx_dma_recovering(up) ||
 	       (up->em485 && !up->em485->tx_stopped &&
 		!(up->port.rs485.flags & SER_RS485_RX_DURING_TX));
 }
@@ -272,7 +314,7 @@ static inline void serial8250_mask_rx(struct uart_8250_port *up)
 	up->ier &= ~(UART_IER_RLSI | UART_IER_RDI);
 	/* OMAP restores the shadow under this lock before allowing access. */
 	if (!up->rpm_suspended)
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 }
 
 static inline u32 serial_dl_read(struct uart_8250_port *up)
@@ -293,7 +335,7 @@ static inline void serial8250_set_THRI(struct uart_8250_port *up)
 	if (up->ier & UART_IER_THRI)
 		return;
 	up->ier |= UART_IER_THRI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 
 	/* Some UARTs miss the interrupt if THRE is already asserted. */
 	if ((up->bugs & UART_BUG_TXEN) && (serial_lsr_in(up) & UART_LSR_THRE))
@@ -309,7 +351,7 @@ static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
 		return false;
 	up->ier &= ~UART_IER_THRI;
 	if (!up->rpm_suspended)
-		serial_out(up, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 	return true;
 }
 
@@ -502,9 +544,9 @@ extern void serial8250_tx_dma_flush(struct uart_8250_port *);
 int serial8250_tx_dma_submit(struct uart_8250_port *p, struct scatterlist *sgl,
 			      unsigned int nents, unsigned int count);
 extern int serial8250_rx_dma(struct uart_8250_port *);
-extern void serial8250_rx_dma_flush(struct uart_8250_port *);
+int serial8250_rx_dma_flush(struct uart_8250_port *p);
 extern int serial8250_request_dma(struct uart_8250_port *);
-extern void serial8250_release_dma(struct uart_8250_port *);
+extern void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx);
 
 static inline void serial8250_do_prepare_tx_dma(struct uart_8250_port *p)
 {
@@ -532,7 +574,7 @@ static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 
 static inline bool serial8250_tx_dma_blocked(struct uart_8250_dma *dma)
 {
-	return dma->shutting_down || serial8250_tx_dma_defer(dma);
+	return dma->shutting_down || dma->divisor_pending || serial8250_tx_dma_defer(dma);
 }
 
 /* Called with the port locked after DMA completion or cancellation. */
@@ -544,10 +586,16 @@ static inline void serial8250_tx_dma_restart(struct uart_8250_port *p,
 
 	if (p->dma->shutting_down || p->tx_shutdown || serial8250_tx_dma_defer(p->dma))
 		return;
+	if (p->rpm_suspended) {
+		p->rpm_tx_pending = true;
+		return;
+	}
 
 	/* Apply deferred register changes even if TX stays idle. */
 	if (p->dma->finish_tx_dma)
 		p->dma->finish_tx_dma(p);
+	if (p->dma->divisor_pending)
+		return;
 
 	/*
 	 * RS-485 may have been reconfigured since the previous transfer.
@@ -604,7 +652,7 @@ static inline void serial8250_tx_dma_resume(struct uart_8250_port *p)
 
 	lockdep_assert_held_once(&p->port.lock);
 	if (dma->tx_state != UART8250_TX_PAUSED || dma->setting_termios ||
-	    dma->shutting_down || p->tx_shutdown)
+	    dma->shutting_down || p->tx_shutdown || dma->divisor_pending)
 		return;
 
 	/* The driver setter returns before serial core publishes software CTS. */
@@ -648,12 +696,17 @@ static inline int serial8250_rx_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
-static inline void serial8250_rx_dma_flush(struct uart_8250_port *p) { }
+
+static inline int serial8250_rx_dma_flush(struct uart_8250_port *p)
+{
+	return 0;
+}
+
 static inline int serial8250_request_dma(struct uart_8250_port *p)
 {
 	return -1;
 }
-static inline void serial8250_release_dma(struct uart_8250_port *p) { }
+static inline void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx) { }
 
 static inline bool serial8250_tx_dma_running(struct uart_8250_port *p)
 {
diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 9bacbfcb2d55..68701544093f 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -94,7 +94,7 @@ static void bcm2835aux_enable_rx_irq(struct uart_port *port)
 	if (serial8250_rx_blocked(up))
 		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void bcm2835aux_set_autoflow(struct uart_port *port, tcflag_t cflag,
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 749b74ab0869..2aac42ae47bf 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -869,7 +869,7 @@ static void serial_8250_overrun_backoff_work(struct work_struct *work)
 	up->overrun_retry_ms = 0;
 	if (err || up->rpm_suspended)
 		return;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_reset_slot(struct uart_8250_port *uart)
@@ -979,7 +979,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.rs485_rx_during_tx_gpio = NULL;
 	uart->rs485_start_tx	= up->rs485_start_tx;
 	uart->rs485_stop_tx	= up->rs485_stop_tx;
-	uart->lsr_save_mask	= up->lsr_save_mask;
+	uart->lsr_save_mask	= up->lsr_save_mask ?: LSR_SAVE_FLAGS;
 	uart->dma		= up->dma;
 
 	uart_set_cons_flow_enabled(&uart->port, uart_cons_flow_enabled(&up->port) | cons_flow);
@@ -1079,9 +1079,6 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 			uart->port.irq);
 	}
 
-	if (!uart->lsr_save_mask)
-		uart->lsr_save_mask = LSR_SAVE_FLAGS;	/* Use default LSR mask */
-
 	return 0;
 }
 
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index def9802abc60..18671e09125e 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -4,6 +4,9 @@
  *
  * Copyright (C) 2013 Intel Corporation
  */
+#include <linux/delay.h>
+#include <linux/jiffies.h>
+#include <linux/minmax.h>
 #include <linux/pm_runtime.h>
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
@@ -174,55 +177,271 @@ static enum dma_status serial8250_rx_dma_status(struct uart_8250_port *p,
 	return status;
 }
 
-static void __dma_rx_complete(struct uart_8250_port *p, bool flush)
+static void serial8250_rx_dma_copy(struct uart_8250_port *p,
+				   const struct dma_tx_state *state)
 {
-	struct uart_8250_dma	*dma = p->dma;
-	struct tty_port		*tty_port = &p->port.state->port;
-	struct dma_tx_state	state;
-	enum dma_status		dma_status;
-	int			count, copied;
-
-	/*
-	 * New DMA Rx can be started during the completion handler before it
-	 * could acquire port's lock and it might still be ongoing. Don't to
-	 * anything in such case.
-	 */
-	dma_status = serial8250_rx_dma_status(p, &state);
-	if (dma_status == DMA_IN_PROGRESS)
-		return;
+	struct uart_8250_dma *dma = p->dma;
+	struct tty_port *tty_port = &p->port.state->port;
+	size_t count, copied;
 
-	/* Only an explicit flush can consume a paused transfer at shutdown. */
-	if (dma->shutting_down && dma_status != DMA_COMPLETE &&
-	    !(flush && dma_status == DMA_PAUSED))
+	if (WARN_ON_ONCE(state->residue > dma->rx_size))
 		return;
-
-	count = dma->rx_size - state.residue;
-
+	count = dma->rx_size - state->residue;
 	copied = tty_insert_flip_string(tty_port, dma->rx_buf, count);
 	p->port.icount.buf_overrun += count - copied;
 	p->port.icount.rx += count;
-	dma->rx_running = 0;
 
 	tty_flip_buffer_push(tty_port);
 }
 
+static void serial8250_rx_dma_recover(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+
+	/* Keep PIO and new descriptors out until the worker stops the channel. */
+	dma->rx_err = true;
+	dma->rx_terminating = true;
+	if (!dma->rx_pause_pending)
+		serial8250_out_IER(p, p->ier);
+}
+
+/* Try to obtain a stable residue before retiring the current descriptor. */
+static int serial8250_rx_dma_try_flush(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	struct dma_tx_state state;
+	enum dma_status status;
+	int ret;
+
+	lockdep_assert_held_once(&p->port.lock);
+	if (dma->flush_rx_dma) {
+		ret = dma->flush_rx_dma(p);
+		if (ret == -EAGAIN)
+			goto retry;
+		if (ret)
+			goto recover;
+		dma->rx_terminating = true;
+		/* K3 can access the FIFO until the provider barrier returns. */
+		if (dma->rx_pause_pending) {
+			serial8250_out_IER(p, p->ier);
+			return -EINPROGRESS;
+		}
+		return 0;
+	}
+
+	ret = dmaengine_pause(dma->rxchan);
+	status = serial8250_rx_dma_status(p, &state);
+	if (status == DMA_ERROR) {
+		ret = -EIO;
+		goto recover;
+	}
+	if (ret && status != DMA_COMPLETE) {
+		if (ret == -ENOSYS || ret == -EOPNOTSUPP)
+			goto recover;
+		/*
+		 * Hardware may be idle before the provider publishes completion.
+		 * Leave the descriptor alive and retry outside interrupt context;
+		 * copying its buffer is not safe until it stops.
+		 */
+		goto retry;
+	}
+	/* Some providers still report IN_PROGRESS after a successful pause. */
+	serial8250_rx_dma_copy(p, &state);
+	if (dma->shutting_down) {
+		/* Release will terminate the paused channel outside the lock. */
+		dma->rx_running = 0;
+		return 0;
+	}
+	dma->rx_terminating = true;
+	ret = dmaengine_terminate_async(dma->rxchan);
+	if (ret)
+		goto recover;
+
+	/* DMA released the FIFO; retain the buffer until callbacks retire. */
+	dma->rx_running = 0;
+	return 0;
+
+retry:
+	if (!dma->rx_pause_pending) {
+		dma->rx_pause_pending = true;
+		dma->rx_pause_deadline = jiffies + HZ;
+		serial8250_out_IER(p, p->ier);
+	}
+	return ret;
+
+recover:
+	serial8250_rx_dma_recover(p);
+	return ret;
+}
+
 static void dma_rx_complete(void *param)
 {
 	struct uart_8250_port *p = param;
 	struct uart_8250_dma *dma = p->dma;
-	unsigned long flags;
+	struct dma_tx_state state;
+	enum dma_status status;
 
 	if (READ_ONCE(dma->rx_query) == current)
 		return;
 
-	uart_port_lock_irqsave(&p->port, &flags);
-	if (dma->rx_running)
-		__dma_rx_complete(p, false);
+	guard(uart_port_lock_irqsave)(&p->port);
+
+	if (dma->shutting_down)
+		return;
+	if (dma->rx_pause_pending && !dma->rx_terminating) {
+		/* Completion can resolve a failed pause before the next retry. */
+		mod_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+		return;
+	}
+	if (dma->rx_terminating)
+		return;
+	if (dma->rx_running) {
+		status = serial8250_rx_dma_status(p, &state);
+		if (status == DMA_ERROR) {
+			if (dma->finish_rx_dma)
+				dma->finish_rx_dma(p);
+			serial8250_rx_dma_recover(p);
+			queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+			return;
+		}
+		if (status != DMA_COMPLETE)
+			return;
+		serial8250_rx_dma_copy(p, &state);
+		dma->rx_running = 0;
+	}
+
+	/* A deferred bank change may have dropped the port lock to wait for BUSY. */
+	if (dma->setting_termios)
+		return;
+	/* Preserve LSR read side effects when stop_rx() has disabled resubmission. */
+	if ((serial_lsr_in(p) & UART_LSR_DR) && (p->ier & UART_IER_RDI))
+		dma->rx_dma(p);
+}
+
+static void serial8250_rx_dma_retry(struct uart_8250_dma *dma, unsigned long limit)
+{
+	unsigned long delay = dma->rx_retry_delay ?: 1;
+
+	dma->rx_retry_delay = min(delay * 2, (unsigned long)HZ);
+	queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, min(delay, limit));
+}
+
+static void serial8250_rx_dma_restart_tx(struct uart_8250_port *p)
+{
+	struct uart_port *port = &p->port;
+	struct uart_8250_dma *dma = p->dma;
+
+	if (!dma->rx_tx_pending)
+		return;
+	dma->rx_tx_pending = false;
+	if (serial8250_tx_ready(port))
+		port->ops->start_tx(port);
+}
+
+/* PIO may service the FIFO, but wait for teardown before changing direction. */
+static void serial8250_rx_dma_retire_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(work, struct uart_8250_dma, rx_retire_work);
+	struct uart_8250_port *p = dma->port;
+
+	dmaengine_synchronize(dma->rxchan);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_terminating = false;
+		if (dma->shutting_down)
+			return;
+		if (!dma->rx_tx_pending) {
+			if (dma->rx_retired)
+				dma->rx_retired(p);
+			return;
+		}
+	}
+
+	guard(serial8250_rpm)(p);
+	guard(uart_port_lock_irqsave)(&p->port);
+	if (!dma->shutting_down)
+		serial8250_rx_dma_restart_tx(p);
+}
+
+static void serial8250_rx_dma_flush_work(struct work_struct *work)
+{
+	struct uart_8250_dma *dma = container_of(to_delayed_work(work),
+						struct uart_8250_dma, rx_flush_work);
+	struct uart_8250_port *p = dma->port;
+	bool recover, restore_rx, timed_out = false, warn_pio = false;
+	int pause_error = 0;
+	int ret;
+
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		/* Shutdown cancels this work and drains both channels. */
+		if (dma->shutting_down || (!dma->rx_pause_pending &&
+					   !(dma->rx_terminating && dma->rx_running)))
+			return;
+
+		if (!dma->rx_terminating) {
+			ret = serial8250_rx_dma_try_flush(p);
+			if (!dma->rx_terminating) {
+				unsigned long now = jiffies;
+
+				if (time_before(now, dma->rx_pause_deadline)) {
+					serial8250_rx_dma_retry(dma, dma->rx_pause_deadline - now);
+					return;
+				}
+
+				dma->rx_terminating = true;
+				pause_error = ret;
+				timed_out = true;
+			}
+			dma->rx_retry_delay = 0;
+		}
+
+		recover = dma->rx_running;
+		restore_rx = recover || dma->rx_pause_pending;
+	}
+	if (timed_out)
+		dev_warn(p->port.dev, "RX DMA pause timed out: %d; discarding pending data\n",
+			 pause_error);
+
+	if (recover) {
+		ret = dmaengine_terminate_async(dma->rxchan);
+		if (ret) {
+			dev_err_ratelimited(p->port.dev, "failed to stop RX DMA: %d\n", ret);
+			guard(uart_port_lock_irqsave)(&p->port);
+			dma->rx_err = true;
+			if (!dma->shutting_down)
+				serial8250_rx_dma_retry(dma, HZ);
+			return;
+		}
+	}
+	dmaengine_synchronize(dma->rxchan);
+
+	if (restore_rx)
+		serial8250_rpm_get(p);
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_pause_pending = false;
+		dma->rx_terminating = false;
+		dma->rx_running = 0;
+		dma->rx_retry_delay = 0;
+		if (dma->shutting_down || !restore_rx)
+			break;
+
+		if (dma->rx_clear_pending) {
+			/* New output may already be in the transmit FIFO. */
+			serial_out(p, UART_FCR, (p->fcr & ~UART_FCR_CLEAR_XMIT) |
+						UART_FCR_CLEAR_RCVR);
+			dma->rx_clear_pending = false;
+		}
 
-	/* Deliver a completed block on suspend, but don't rearm the UART. */
-	if (!dma->shutting_down && !dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
-		p->dma->rx_dma(p);
-	uart_port_unlock_irqrestore(&p->port, flags);
+		/* Apply current enables, including any intervening stop_rx(). */
+		if (dma->rx_recovered)
+			dma->rx_recovered(p);
+		serial8250_out_IER(p, p->ier);
+		serial8250_rx_dma_restart_tx(p);
+		warn_pio = dma->rx_err;
+	}
+	if (restore_rx)
+		serial8250_rpm_put(p);
+	if (warn_pio)
+		dev_warn(p->port.dev, "RX DMA failed, using PIO\n");
 }
 
 int serial8250_tx_dma(struct uart_8250_port *p)
@@ -241,7 +460,7 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 
 	if (up->x_char && dma->tx_state == UART8250_TX_RUNNING) {
 		/* If DMA can't pause, completion will retry the priority byte. */
-		if (!dma->shutting_down && !dma->setting_termios &&
+		if (!dma->shutting_down && !dma->divisor_pending && !dma->setting_termios &&
 		    serial8250_tx_dma_pause(p))
 			serial8250_tx_dma_resume(p);
 		return 0;
@@ -374,6 +593,9 @@ void serial8250_tx_dma_flush(struct uart_8250_port *p)
 	if (!dma)
 		return;
 
+	/* A flush also cancels a start waiting for RX turnaround. */
+	if (!p->port.x_char && kfifo_is_empty(&p->port.state->port.xmit_fifo))
+		dma->rx_tx_pending = false;
 	if (!serial8250_tx_dma_active(dma))
 		return;
 
@@ -504,16 +726,19 @@ void serial8250_end_termios(struct uart_8250_port *up)
 		serial8250_tx_dma_resume(up);
 	}
 }
+EXPORT_SYMBOL_NS_GPL(serial8250_end_termios, "SERIAL_8250");
 
 int serial8250_rx_dma(struct uart_8250_port *p)
 {
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->shutting_down || dma->rx_running)
+	if (dma->shutting_down || p->rx_stopped || dma->rx_running ||
+	    serial8250_rx_dma_recovering(p))
 		return 0;
-
-	serial8250_do_prepare_rx_dma(p);
+	/* Keep draining via PIO until a half-duplex direction change starts. */
+	if (dma->rx_err || dma->rx_terminating || dma->rx_tx_pending)
+		return -EIO;
 
 	desc = dmaengine_prep_slave_single(dma->rxchan, dma->rx_addr,
 					   dma->rx_size, DMA_DEV_TO_MEM,
@@ -521,28 +746,58 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	if (!desc)
 		return -EBUSY;
 
-	dma->rx_running = 1;
+	serial8250_do_prepare_rx_dma(p);
 	dmaengine_desc_set_callback(desc, dma_rx_complete, NULL, p);
 
 	dma->rx_cookie = dmaengine_submit(desc);
+	if (dma_submit_error(dma->rx_cookie)) {
+		if (dma->finish_rx_dma)
+			dma->finish_rx_dma(p);
+		return dma->rx_cookie;
+	}
 
+	dma->rx_running = 1;
 	dma_async_issue_pending(dma->rxchan);
 
 	return 0;
 }
 
-void serial8250_rx_dma_flush(struct uart_8250_port *p)
+int serial8250_rx_dma_flush(struct uart_8250_port *p)
 {
 	struct uart_8250_dma *dma = p->dma;
+	int ret;
 
-	if (!dma || !dma->rxchan || !dma->rx_running)
-		return;
+	lockdep_assert_held_once(&p->port.lock);
 
-	dmaengine_pause(dma->rxchan);
-	__dma_rx_complete(p, true);
-	/* A terminated cookie may later report COMPLETE with no valid residue. */
-	dma->rx_running = 0;
-	dmaengine_terminate_async(dma->rxchan);
+	if (!dma || !dma->rxchan ||
+	    (dma->rx_dma != serial8250_rx_dma && !dma->flush_rx_dma))
+		return 0;
+	if (!serial8250_rx_dma_running(p))
+		return serial8250_rx_dma_recovering(p) ? -EINPROGRESS : 0;
+	/* A late interrupt must not hand a still-active receiver to PIO. */
+	if (dma->shutting_down)
+		return -ESHUTDOWN;
+	if (dma->rx_terminating)
+		return -EIO;
+	if (dma->rx_pause_pending) {
+		/* Suspend owns the last chance to collect a completed transfer. */
+		if (READ_ONCE(p->port.suspended))
+			return serial8250_rx_dma_try_flush(p);
+		return -EAGAIN;
+	}
+
+	if (dma->finish_rx_dma)
+		dma->finish_rx_dma(p);
+	ret = serial8250_rx_dma_try_flush(p);
+	if (ret) {
+		queue_delayed_work(system_freezable_wq, &dma->rx_flush_work, 0);
+	} else if (dma->rxchan->device->device_synchronize) {
+		queue_work(system_freezable_wq, &dma->rx_retire_work);
+	} else {
+		/* No sleepable provider barrier. Callbacks check the live cookie. */
+		dma->rx_terminating = false;
+	}
+	return ret;
 }
 EXPORT_SYMBOL_GPL(serial8250_rx_dma_flush);
 
@@ -556,6 +811,12 @@ static void serial8250_dma_reset_state(struct uart_8250_dma *dma)
 	dma->termios_rejected = false;
 	dma->setting_termios = false;
 	dma->rx_running = 0;
+	dma->rx_terminating = false;
+	dma->rx_pause_pending = false;
+	dma->rx_retry_delay = 0;
+	dma->rx_clear_pending = false;
+	dma->rx_tx_pending = false;
+	dma->rx_err = false;
 }
 
 int serial8250_request_dma(struct uart_8250_port *p)
@@ -666,6 +927,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 
 	dma->port = p;
 	INIT_DELAYED_WORK(&dma->tx_flush_work, serial8250_tx_dma_flush_work);
+	INIT_DELAYED_WORK(&dma->rx_flush_work, serial8250_rx_dma_flush_work);
+	INIT_WORK(&dma->rx_retire_work, serial8250_rx_dma_retire_work);
 
 	scoped_guard(uart_port_lock_irqsave, &p->port) {
 		serial8250_dma_reset_state(dma);
@@ -687,7 +950,40 @@ int serial8250_request_dma(struct uart_8250_port *p)
 }
 EXPORT_SYMBOL_GPL(serial8250_request_dma);
 
-void serial8250_release_dma(struct uart_8250_port *p)
+static void serial8250_rx_dma_final_flush(struct uart_8250_port *p)
+{
+	struct uart_8250_dma *dma = p->dma;
+	ktime_t deadline = ktime_add_ms(ktime_get(), 20);
+	s64 remaining;
+	int ret = -ETIMEDOUT;
+
+	/* The worker is stopped; a still-live tty needs its completed prefix. */
+	for (;;) {
+		{
+			guard(uart_port_lock_irqsave)(&p->port);
+
+			if (!dma->rx_running || dma->rx_terminating)
+				return;
+			if (ktime_compare(ktime_get(), deadline) >= 0)
+				break;
+			ret = serial8250_rx_dma_try_flush(p);
+			if (!dma->rx_running || dma->rx_terminating)
+				return;
+			if (time_after_eq(jiffies, dma->rx_pause_deadline))
+				break;
+		}
+		remaining = ktime_us_delta(deadline, ktime_get());
+		if (remaining <= 0)
+			break;
+		usleep_range(min_t(s64, 5000, remaining), min_t(s64, 10000, remaining));
+	}
+
+	dev_warn(p->port.dev,
+		 "RX DMA pause timed out during shutdown: %d; pending data may be lost\n",
+		 ret);
+}
+
+void serial8250_release_dma(struct uart_8250_port *p, bool keep_rx)
 {
 	struct uart_8250_dma *dma = p->dma;
 
@@ -695,10 +991,18 @@ void serial8250_release_dma(struct uart_8250_port *p)
 		return;
 
 	cancel_delayed_work_sync(&dma->tx_flush_work);
+	cancel_delayed_work_sync(&dma->rx_flush_work);
+	cancel_work_sync(&dma->rx_retire_work);
+	if (keep_rx)
+		serial8250_rx_dma_final_flush(p);
 
 	/* Release RX resources */
 	dmaengine_terminate_sync(dma->rxchan);
-	dma->rx_running = 0;
+	scoped_guard(uart_port_lock_irqsave, &p->port) {
+		dma->rx_running = 0;
+		dma->rx_terminating = false;
+		dma->rx_pause_pending = false;
+	}
 	dma_free_coherent(dmaengine_get_dma_device(dma->rxchan), dma->rx_size,
 			  dma->rx_buf, dma->rx_addr);
 	dma_release_channel(dma->rxchan);
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3a31bf33f6d8..03ea437b47bd 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -332,7 +332,7 @@ static void mxpcie8250_unthrottle(struct uart_port *port)
 	if (serial8250_rx_blocked(up))
 		return;
 	up->ier |= UART_IER_RLSI | UART_IER_RDI;
-	serial_out(up, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void mxpcie8250_rx_chars(struct uart_8250_port *up)
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 2574a3523974..4387a9fced38 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -996,7 +996,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_OMAP_IER2, serial_in(up, UART_OMAP_IER2) &
 			   ~UART_OMAP_IER2_RHR_IT_DIS);
 
-	serial8250_release_dma(up);
+	serial8250_release_dma(up, false);
 	up->dma = NULL;
 	if (!accessible)
 		return;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index e6fea9a6a060..5f8ee638369e 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1290,6 +1290,17 @@ static void serial8250_stop_rx(struct uart_port *port)
 	serial8250_mask_rx(up);
 }
 
+/* A failed flush leaves RX masked until the worker can reset the FIFO. */
+static void serial8250_clear_rx_fifo(struct uart_8250_port *up)
+{
+	if (serial8250_rx_dma_flush(up)) {
+		up->dma->rx_clear_pending = true;
+		return;
+	}
+
+	serial8250_clear_and_reinit_fifos(up);
+}
+
 /**
  * serial8250_em485_stop_tx() - generic ->rs485_stop_tx() callback
  * @p: uart 8250 port
@@ -1317,8 +1328,6 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 	 * Enable previously disabled RX interrupts.
 	 */
 	if (!(p->port.rs485.flags & SER_RS485_RX_DURING_TX)) {
-		serial8250_clear_and_reinit_fifos(p);
-
 		if (toggle_ier) {
 			/*
 			 * Port locked to synchronize UART_IER access against
@@ -1330,9 +1339,13 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 			 */
 			lockdep_assert_held_once(&p->port.lock);
 
+			serial8250_clear_rx_fifo(p);
 			if (!serial8250_rx_masked(p))
 				p->ier |= UART_IER_RLSI | UART_IER_RDI;
-			serial_port_out(&p->port, UART_IER, p->ier);
+			serial8250_out_IER(p, p->ier);
+		} else {
+			/* The console clears its own IER and never uses DMA. */
+			serial8250_clear_and_reinit_fifos(p);
 		}
 	}
 }
@@ -1554,7 +1567,7 @@ void serial8250_em485_start_tx(struct uart_8250_port *up, bool toggle_ier)
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_start_tx);
 
-/* Returns false, if start_tx_timer was setup to defer TX start */
+/* Return false when RX retirement or the pre-send timer defers TX. */
 static bool start_tx_rs485(struct uart_port *port)
 {
 	struct uart_8250_port *up = up_to_u8250p(port);
@@ -1566,6 +1579,14 @@ static bool start_tx_rs485(struct uart_port *port)
 	em485->active_timer = NULL;
 
 	if (em485->tx_stopped) {
+		/* Retire RX before changing direction or generating local echo. */
+		if (!(port->rs485.flags & SER_RS485_RX_DURING_TX) &&
+		    (serial8250_rx_dma_flush(up) || (up->dma && up->dma->rx_terminating))) {
+			up->dma->rx_tx_pending = true;
+			serial8250_clear_THRI(up);
+			serial8250_rpm_put_tx(up);
+			return false;
+		}
 		em485->tx_stopped = false;
 
 		up->rs485_start_tx(up, true);
@@ -1606,7 +1627,7 @@ static void serial8250_start_tx(struct uart_port *port)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&port->lock);
 
-	if (up->tx_shutdown ||
+	if (up->tx_shutdown || (up->dma && (up->dma->rx_tx_pending || up->dma->divisor_pending)) ||
 	    (!port->x_char && kfifo_is_empty(&port->state->port.xmit_fifo) &&
 	     !serial8250_tx_restart_needed(port)))
 		return;
@@ -1656,7 +1677,7 @@ static void serial8250_disable_ms(struct uart_port *port)
 
 	up->ier &= ~UART_IER_MSI;
 	if (!up->rpm_suspended)
-		serial_port_out(port, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_enable_ms(struct uart_port *port)
@@ -1677,7 +1698,7 @@ static void serial8250_enable_ms(struct uart_port *port)
 	if (up->rpm_suspended)
 		pm_request_resume(port->dev);
 	else
-		serial_port_out(port, UART_IER, up->ier);
+		serial8250_out_IER(up, up->ier);
 }
 
 void serial8250_read_char(struct uart_8250_port *up, u16 lsr)
@@ -1773,6 +1794,8 @@ void serial8250_tx_chars(struct uart_8250_port *up)
 
 	/* A late or backup interrupt must not bypass RS-485 setup. */
 	if (up->tx_shutdown ||
+	    (up->dma && (up->dma->rx_tx_pending || up->dma->divisor_pending ||
+			 up->dma->setting_termios)) ||
 	    (up->em485 && up->em485->active_timer == &up->em485->start_tx_timer))
 		return;
 
@@ -1878,7 +1901,7 @@ unsigned int serial8250_modem_status(struct uart_8250_port *up)
 }
 EXPORT_SYMBOL_GPL(serial8250_modem_status);
 
-static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
+static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir, u16 *status)
 {
 	switch (iir & 0x3f) {
 	case UART_IIR_THRI:
@@ -1898,8 +1921,14 @@ static bool handle_rx_dma(struct uart_8250_port *up, unsigned int iir)
 		fallthrough;
 	case UART_IIR_RLSI:
 	case UART_IIR_RX_TIMEOUT:
-		serial8250_rx_dma_flush(up);
-		return true;
+		if (!serial8250_rx_dma_running(up))
+			return true;
+		if (serial8250_rx_dma_flush(up))
+			return false;
+
+		/* DMA may have consumed the last byte since the IRQ's LSR read. */
+		*status = serial_lsr_in(up);
+		return *status & (UART_LSR_DR | UART_LSR_BI);
 	}
 	return up->dma->rx_dma(up);
 }
@@ -1919,6 +1948,9 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 
 	lockdep_assert_held_once(&port->lock);
 
+	if (up->dma && up->dma->shutting_down)
+		return;
+
 	status = serial_lsr_in(up);
 
 	/*
@@ -1926,7 +1958,14 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 	 * stuck in the ISR.
 	 */
 	if (!(status & UART_LSR_DR) && (status & UART_LSR_FIFOE))
-		serial8250_clear_and_reinit_fifos(up);
+		serial8250_clear_rx_fifo(up);
+
+	if (serial8250_rx_dma_recovering(up))
+		skip_rx = true;
+	/* A modem IRQ can report DR even while the RX IRQs are masked. */
+	if (up->em485 && !up->em485->tx_stopped &&
+	    !(port->rs485.flags & SER_RS485_RX_DURING_TX))
+		skip_rx = true;
 
 	/*
 	 * If port is stopped and there are no error conditions in the
@@ -1954,7 +1993,7 @@ void serial8250_handle_irq_locked(struct uart_port *port, unsigned int iir)
 				tty_kref_put(tty);
 			}
 		}
-		if (!up->dma || handle_rx_dma(up, iir))
+		if (!up->dma || handle_rx_dma(up, iir, &status))
 			status = serial8250_rx_chars(up, status);
 	}
 	serial8250_modem_status(up);
@@ -2672,11 +2711,10 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
 		if (up->dma) {
+			if (up->dma->rx_running && !up->dma->rx_pause_pending &&
+			    up->dma->finish_rx_dma)
+				up->dma->finish_rx_dma(up);
 			up->dma->shutting_down = true;
-			if (keep_rx)
-				serial8250_rx_dma_flush(up);
-			else
-				up->dma->rx_running = 0;
 		}
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
@@ -2685,7 +2723,7 @@ void serial8250_do_shutdown(struct uart_port *port)
 	synchronize_irq(port->irq);
 
 	if (up->dma)
-		serial8250_release_dma(up);
+		serial8250_release_dma(up, keep_rx);
 
 	serial8250_em485_finish_shutdown(up);
 
@@ -3043,7 +3081,7 @@ static void serial8250_set_ier(struct uart_port *port, struct ktermios *termios)
 	if (up->capabilities & UART_CAP_RTOIE)
 		up->ier |= UART_IER_RTOIE;
 
-	serial_port_out(port, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static void serial8250_set_efr(struct uart_port *port, struct ktermios *termios)

-- 
2.53.0

