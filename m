Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996753;
	b=ZLOBCgtj46WJITnBgO0yhz3mxW6AsS/kWPlQOAmjOEo6UaH63WUXo1T0j/dCHTjA4XcZ
	 ssYN0RJprEOMkYyy7Ey3ky4aykAkuiMo5ADR4ileMvtykU37AB88USBEGi/FvCdPWRhVy
	 4T0LK0GXvgMrYwVNxOplFUBH5/f6w1eMqIfa19EII17Bf2CJOJQfR8l+3lzmocOMXiOhp
	 7tlhn6Vrstg+4w7nYkTgEOt6r+ScdJ49Nvmwc1HW53vkHxOIkGrY0o8pdAOBG3Yey8SqY
	 2j+YfSOD62omAJUNS4KwGQvOObcgoVtBbA0uqTv4OK4tBo5ia+d8eqf5m2FA5FW4Oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Kags1+KikEtNdMzKPvtnT9DXZsSuPAjEQ6uRnzN6kE=;
	b=nBqr/p6McV+qDO1YzSuKoq758ksWbVEyfGa0cqs9ATPaGweTMrfW4ra3yy3V0GTJroSt
	 0oRw5cFCPEsh10YK07ai1cJyp8Z/6bSdBIbeEaNvvWAebklA3ESaw6iLzAEfyc74NY5fz
	 MdLH7UnCtLSYT4IMAWD3iGVKw2R2ZR5c2GTJAEbYi4zEd4/ZXpxfnwPJlCD+Z8oXfdYK8
	 fCxX9C5g1RPEJL5yk10gUChhKv3KGzZk6x5uttlQFx0DDgYV6dBwfLWn9kIqui1ArHlOc
	 JqMZzS+rQ2fDJ8PIFsXIjrhAjpFw6JbGviLN+dVrkVMqd42ymCRhmUmZB3JnHmB++PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezSUFwxz;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F73606B900
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F73606B900
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezSUFwxz
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86649c36fa0so1332893a34.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996752; x=1798601552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Kags1+KikEtNdMzKPvtnT9DXZsSuPAjEQ6uRnzN6kE=;
        b=ezSUFwxzFhtMmN5NgdCxpHpD4LNrG1qR8U81o1cGFmv1u3evxWAnK6yJM0r6qxLKfb
         qJW/HDKZfpYdwThDIB5qcVV0cqSAmtswykLKDXHdhoNLqJFlOaZ0g9RUJS7J2Qh/SnV7
         2tHnZjhpaQbQwgqaiijKMlp2aQiTGg7RBC1bvcVM25rGQRKbw1sobq25ffCACrbzmFKm
         +vQWpvLiju3oTp7nrZ5T0TerbUce33S2TW4Qg5e9WDec8Qf8ETZ782DujXns9/TeUnAy
         dwoL2ZIWD/J4OkqGUvQd20n745Ef/bKCZz674unZqdNiH/C4LXY1OQuf3HP2OMKvae4F
         PofQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996752; x=1798601552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Kags1+KikEtNdMzKPvtnT9DXZsSuPAjEQ6uRnzN6kE=;
        b=BiZlrvcA69bQQYwZkoPYknCsg9zECYU3e4jdf4LGX/yxAYqeFEmX6WOtRZIPnWsBu+
         L1n8wqZI3RN2d/wmgSLW4G+RvPfPYOg456RxyM0wCeY1mDl0zmfh4LeJ0c+d4VeTN8yy
         WyQOt1C3dFVLmlVfK+gk1hkH9Ln43dpGFvbhTvZkZjbG7dVtlfhB/ZZU59AMvJcVM7LF
         jrqSrgTu6keG4EcMNSNQjySGjHnXRuqXlGzxQ5iYQD7qVyNHMcByK2XPw0ZvpJ7HyFHT
         JFsC+GxWrYq03b5dHStj5OWq176dmde2V1Okjaz8vjSJyhDtvXZ0nj1gJMuEtrYBTtoe
         xaEg==
X-Gm-Message-State: AB4q+uHw60iSUXAkMaOLWMCsy2bTM2zquRT1cXx2ZHoWH4wiZxTJjD9d
	kUdFgvNPv8S2tUH2ymbUJsDNOZV4yfvcJlxEk5gOV1A6F5rr6y4wps1/
X-Gm-Gg: AZFdTZdgCGbUzNusrROt4Um1veQOB8Tdv5udazBpkAHOg+Y2N8VGwMQ5leKTujqpTrN
	IcHUfdFOglRzOSas+JCkL/LNvQC0EnDYwRptj0kCytcYllWnVWjoFIiSBsQjix7WD3YxGML6izz
	0GowqFDZS6m9X1Av5aNGcc2mOjYmd3c7pzGl9SigKYrGQ9uxMQdNtirZ1Tzbtwg75HMA/iMUAhP
	+DKJRdSqnDAalncjp9sKq4hJR/ZAHHX3DeNf/v1zPKVfK7/xarbz8PvkTu2hcrLFzpuRN1zAA/8
	G9tB+IwScGPzH6c+W0wx1bFzYYz/Sut1Rvmvhl4SNYm/layhLIm5iRUySQvLJDuLCMrCTcnQmcq
	gQr7Qtk9lsMIyYmYv9XpJB0Cdo3XzQEYBbp674pfhCf6Zz299v1hxKbKo1NQ8lwk6gQkTdJREJu
	WbmAlUU5TdMRdZ7tgFv8si7LPzx6hykTq/lo4SYQ765Fkfvx75KE2aF2dKiVwmaXa5QDDqbuWDj
	YpGfJnQCyizGLMyZb3vNWXf8DWZHDG0pKfXiRzOZSWz8dbOpmLxDufIMDWcgQACzeF0QPnJUJB6
	XjoEltUXJ+x8ej/+KtTWrDMxNs+B/U0vz9cIHY1+IUir5mKMfyExNfxSdBTNb9Bigcum/LucUtR
	1ZE80cRNF8c7FvW2QwcivHJNn6iqgCFkZ5QrMFN5wOHbol8mKAKAfQe4p/Id0LY87JYSQUE79OJ
	ZZnYx1Z4XkPDcA9fTX9GQKhnUc1dNaAF/dinBXUXjEiUo6mD3g1Z+XdYgZMT6+7tUmuqguBLAdy
	OY=
X-Received: by 2002:a05:6830:6e82:b0:866:5d15:3fe8 with SMTP id 46e09a7af769-8667b50c6eamr3618658a34.26.1797996752248;
        Tue, 22 Dec 2026 19:32:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:03 -0700
Subject: [PATCH v19 21/26] serial: 8250_dw: defer divisor and LCR writes
 across DMA recovery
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-21-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

On DesignWare UARTs, writing LCR or the divisor latch while USR_BUSY
is set is ignored, and clearing the FIFO to recover LCR while RX or TX
DMA owns it corrupts transfers. Spinning on BUSY under port.lock under
continuous RX can also stall atomic callbacks indefinitely.

Defer failed divisor and LCR updates and replay them from DMA
completion hooks and a freezable delayed worker once both directions
permit safe register access. Keep THR and IER writes blocked while
DLAB remains stuck (clearing dlab_stuck in dw8250_idle_exit() once
LCR_DLAB reads back clear), serialize MCR updates with loopback
isolation, sample BUSY once in atomic context and drop port.lock under
the tty mutex in dw8250_restore_work() to wait for RX idle.

Allow dw8250_restore_work() to finish a pending divisor while TX DMA
is paused even when termios_pending is also set, preserving
termios_pending so completion replays it once TX resumes. Cancel
queued retries once both writes succeed and on shutdown, and add
dw8250_finish_rx_dma() for device-flow-controlled RX.

Fixes: cdcea058e510 ("serial: 8250_dw: Avoid serial_outx code duplicate with new dw8250_check_lcr()")
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 394 +++++++++++++++++++++++++++++++++-----
 1 file changed, 347 insertions(+), 47 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 3ea67e2e3b25..1ea4b36f693b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/lockdep.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
@@ -84,6 +85,7 @@ struct dw8250_platform_data {
 struct dw8250_data {
 	struct dw8250_port_data	data;
 	const struct dw8250_platform_data *pdata;
+	struct device		*dev;
 
 	u32			msr_mask_on;
 	u32			msr_mask_off;
@@ -93,10 +95,18 @@ struct dw8250_data {
 
 	unsigned int		uart_16550_compatible:1;
 	unsigned int		in_idle:1;
-	unsigned int		lcr_pending:1;
+	unsigned int		waiting_rx:1;
 
 	u8			idle_mcr;
 	u8			no_int_count;
+
+	/* Register updates deferred until DMA releases the UART. */
+	struct delayed_work	restore_work;
+	unsigned long		restore_delay;
+	unsigned int		lcr_pending:1;
+	unsigned int		dlab_stuck:1;
+	unsigned int		quot;
+	unsigned int		quot_frac;
 };
 
 static inline struct dw8250_data *to_dw8250_data(struct dw8250_port_data *data)
@@ -108,6 +118,9 @@ static inline u32 dw8250_modify_msr(struct uart_port *p, unsigned int offset, u3
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 
+	if (offset == UART_MCR && d->waiting_rx)
+		return d->idle_mcr;
+
 	/* Override any modem control signals if needed */
 	if (offset == UART_MSR) {
 		value |= d->msr_mask_on;
@@ -117,6 +130,11 @@ static inline u32 dw8250_modify_msr(struct uart_port *p, unsigned int offset, u3
 	return value;
 }
 
+static bool dw8250_dma_active(struct uart_8250_port *up)
+{
+	return IS_ENABLED(CONFIG_SERIAL_8250_DMA) && up->dma && up->dma->txchan;
+}
+
 static void dw8250_idle_exit(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
@@ -128,10 +146,14 @@ static void dw8250_idle_exit(struct uart_port *p)
 	if (up->capabilities & UART_CAP_FIFO)
 		serial_port_out(p, UART_FCR, up->fcr);
 	serial_port_out(p, UART_MCR, d->idle_mcr);
-	serial_port_out(p, UART_IER, up->ier);
+	if (d->dlab_stuck && !(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
+		d->dlab_stuck = false;
+	/* A rejected DLAB clear still aliases IER to the divisor high byte. */
+	if (!d->dlab_stuck)
+		serial8250_out_IER(up, up->ier);
 
 	/* DMA Rx is restarted by IRQ handler as needed. */
-	if (up->dma)
+	if (up->dma && !d->dlab_stuck)
 		serial8250_tx_dma_resume(up);
 
 	d->in_idle = 0;
@@ -144,7 +166,7 @@ static void dw8250_idle_exit(struct uart_port *p)
  *
  * Context: port's lock must be held
  */
-static int dw8250_idle_enter(struct uart_port *p)
+static int dw8250_idle_enter(struct uart_port *p, bool nowait)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
@@ -159,9 +181,18 @@ static int dw8250_idle_enter(struct uart_port *p)
 	if (up->dma && serial8250_tx_dma_stopping(up->dma))
 		return -EBUSY;
 
+	/* A deferred retry must not spin under the port lock on a busy UART. */
+	if (nowait && !uart_lsr_tx_empty(serial_lsr_in(up)))
+		return -EBUSY;
+
 	if (d->uart_16550_compatible)
 		return 0;
 
+	/* Do not reset the FIFO while RX DMA still owns it. */
+	if (serial8250_rx_dma_running(up) && serial8250_rx_dma_flush(up))
+		return -EBUSY;
+
+	/* A failed pause leaves the FIFO in use. Retry the LCR on completion. */
 	if (serial8250_tx_dma_running(up) && !serial8250_tx_dma_pause(up))
 		return -EBUSY;
 
@@ -171,8 +202,11 @@ static int dw8250_idle_enter(struct uart_port *p)
 	/* Prevent triggering interrupt from RBR filling */
 	serial_port_out(p, UART_IER, 0);
 
-	if (up->dma)
-		serial8250_rx_dma_flush(up);
+	if (nowait) {
+		/* Deferred replay waits for the last frame without clearing RX. */
+		serial_port_out(p, UART_MCR, d->idle_mcr | UART_MCR_LOOP);
+		return 0;
+	}
 
 	/*
 	 * Wait until Tx becomes empty + one extra frame time to ensure all bits
@@ -203,7 +237,6 @@ static int dw8250_idle_enter(struct uart_port *p)
 		up->lsr_saved_flags = 0;
 	}
 
-	/* Now guaranteed to have BUSY deasserted? Just sanity check */
 	if (serial_port_in(p, usr_reg) & DW_UART_USR_BUSY) {
 		dw8250_idle_exit(p);
 		return -EBUSY;
@@ -212,38 +245,250 @@ static int dw8250_idle_enter(struct uart_port *p)
 	return 0;
 }
 
-static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
-			       unsigned int quot, unsigned int quot_frac)
+static int dw8250_write_divisor(struct uart_port *p, unsigned int quot,
+				unsigned int quot_frac)
 {
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	struct uart_8250_port *up = up_to_u8250p(p);
-	int ret;
-
-	ret = dw8250_idle_enter(p);
-	if (ret < 0)
-		return;
+	bool was_pending = d->data.dma.divisor_pending;
 
 	serial_port_out(p, UART_LCR, up->lcr | UART_LCR_DLAB);
 	if (!(serial_port_in(p, UART_LCR) & UART_LCR_DLAB))
-		goto idle_failed;
+		return -EBUSY;
 
+	d->dlab_stuck = false;
 	dw8250_set_divisor_dlf(p, quot_frac);
 	serial_dl_write(up, quot);
+	/* The setter can supersede a deferred divisor and inherit its restart. */
+	if (dw8250_dma_active(up) && was_pending &&
+	    d->data.dma.setting_termios)
+		serial8250_tx_dma_defer(&d->data.dma);
 	serial_port_out(p, UART_LCR, up->lcr);
+	if (serial_port_in(p, UART_LCR) & UART_LCR_DLAB) {
+		/* Acknowledge BUSY and retry before dropping the lock. */
+		serial_port_in(p, d->pdata ? d->pdata->usr_reg : DW_UART_USR);
+		serial_port_out(p, UART_LCR, up->lcr);
+		if (serial_port_in(p, UART_LCR) & UART_LCR_DLAB) {
+			d->dlab_stuck = true;
+			return -EBUSY;
+		}
+	}
+	d->data.dma.divisor_pending = false;
+	if (!dw8250_dma_active(up) && was_pending && p->state &&
+	    READ_ONCE(p->state->changing_termios))
+		p->state->restart_after_termios = true;
+	return 0;
+}
 
-idle_failed:
-	dw8250_idle_exit(p);
+static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
+			       unsigned int quot, unsigned int quot_frac)
+{
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	if (!dw8250_idle_enter(p, false)) {
+		bool was_pending = d->data.dma.divisor_pending;
+
+		ret = dw8250_write_divisor(p, quot, quot_frac);
+		dw8250_idle_exit(p);
+		if (!ret) {
+			if (!dw8250_dma_active(up) && was_pending && !d->lcr_pending &&
+			    !up->tx_shutdown && p->state &&
+			    !READ_ONCE(p->state->changing_termios) &&
+			    tty_port_initialized(&p->state->port) &&
+			    serial8250_tx_ready(p))
+				p->ops->start_tx(p);
+			return;
+		}
+	}
+
+	/* The first attempt can fail after the setter has paused TX. */
+	if (d->data.dma.divisor_pending || d->dlab_stuck ||
+	    serial8250_rx_dma_recovering(up) ||
+	    (dw8250_dma_active(up) &&
+	     (up->dma->setting_termios || serial8250_tx_dma_stopping(up->dma)))) {
+		d->quot = quot;
+		d->quot_frac = quot_frac;
+		d->data.dma.divisor_pending = true;
+		serial8250_clear_THRI(up);
+		/* A paused descriptor or stuck DLAB need not generate another callback. */
+		if ((d->data.dma.setting_termios || d->dlab_stuck) &&
+		    !IS_ERR_OR_NULL(READ_ONCE(d->data.uport)) && !up->tx_shutdown)
+			queue_delayed_work(system_freezable_wq, &d->restore_work,
+					   msecs_to_jiffies(100));
+	}
 }
 
-static void dw8250_restore_pending(struct uart_8250_port *up)
+/*
+ * A slow frame can outlast every atomic retry under continuous input.
+ * Only the worker holds the tty mutex against shutdown and clock changes,
+ * and setting_termios keeps TX stopped while port.lock is dropped.
+ */
+static bool dw8250_wait_rx_idle(struct uart_8250_port *up, bool worker)
 {
 	struct uart_port *p = &up->port;
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
+	unsigned int usr_reg = d->pdata ? d->pdata->usr_reg : DW_UART_USR;
+	u32 usr;
+
+	if (d->uart_16550_compatible)
+		return true;
+
+	if (worker && dw8250_dma_active(up) && up->dma->setting_termios) {
+		/* frame_time is the new setting. Allow 12 old bits at 50 baud. */
+		unsigned int us = max(250000U, DIV_ROUND_UP(p->frame_time, NSEC_PER_USEC));
+
+		lockdep_assert_held(&p->state->port.mutex);
+		d->waiting_rx = true;
+		uart_port_unlock_irq(p);
+		read_poll_timeout(serial_port_in, usr, !(usr & DW_UART_USR_BUSY),
+				  50, us, false, p, usr_reg);
+		uart_port_lock_irq(p);
+		d->waiting_rx = false;
+	}
+
+	/* Callbacks only sample BUSY. The worker can wait without port.lock. */
+	return !(serial_port_in(p, usr_reg) & DW_UART_USR_BUSY);
+}
+
+static void dw8250_queue_restore(struct dw8250_data *d)
+{
+	unsigned long delay = d->restore_delay ?: msecs_to_jiffies(100);
+
+	if (IS_ERR_OR_NULL(READ_ONCE(d->data.uport)))
+		return;
+	if (queue_delayed_work(system_freezable_wq, &d->restore_work, delay))
+		d->restore_delay = min(delay * 2, 2UL * HZ);
+}
+
+static void dw8250_restore(struct uart_8250_port *up, bool worker)
+{
+	struct uart_port *p = &up->port;
+	struct dw8250_data *d = to_dw8250_data(p->private_data);
+
+	/*
+	 * A paused descriptor owns the buffer but cannot write THR.
+	 * RX recovery must be able to finish the divisor before TX resumes.
+	 */
+	if (d->waiting_rx || up->tx_shutdown || serial8250_rx_dma_recovering(up) ||
+	    (serial8250_tx_dma_running(up) && up->dma->tx_state != UART8250_TX_PAUSED))
+		return;
+
+	if (!d->data.dma.divisor_pending && !d->lcr_pending)
+		return;
 
+	/* The variant setter may have gated the baud clock outside port.lock. */
+	if (!worker && d->data.dma.setting_termios)
+		goto retry;
+
+	if (dw8250_idle_enter(p, true))
+		goto retry;
+
+	if (!dw8250_wait_rx_idle(up, worker)) {
+		dw8250_idle_exit(p);
+		goto retry;
+	}
+
+	if (d->data.dma.divisor_pending &&
+	    dw8250_write_divisor(p, d->quot, d->quot_frac)) {
+		dw8250_idle_exit(p);
+		goto retry;
+	}
 	if (d->lcr_pending) {
 		serial_port_out(p, UART_LCR, up->lcr);
 		if (!((serial_port_in(p, UART_LCR) ^ up->lcr) & ~UART_LCR_SPAR))
 			d->lcr_pending = false;
 	}
+	dw8250_idle_exit(p);
+	/* Compatible UARTs skip the loopback sequence in idle_exit(). */
+	if (d->uart_16550_compatible && up->dma)
+		serial8250_tx_dma_resume(up);
+
+retry:
+	/* BUSY can outlast the final DMA callback on an otherwise idle port. */
+	if (d->data.dma.divisor_pending || d->lcr_pending)
+		dw8250_queue_restore(d);
+	else {
+		cancel_delayed_work(&d->restore_work);
+		d->restore_delay = 0;
+	}
+}
+
+/* Either channel can be the last one to release the FIFO. */
+static void dw8250_restore_pending(struct uart_8250_port *up)
+{
+	dw8250_restore(up, false);
+}
+
+static void dw8250_rx_recovered(struct uart_8250_port *up)
+{
+#ifdef CONFIG_SERIAL_8250_DMA
+	/* The TX restart calls finish_tx_dma before testing the divisor. */
+	if (dw8250_dma_active(up) && up->dma->divisor_pending && !up->dma->setting_termios &&
+	    !serial8250_tx_dma_running(up)) {
+		serial8250_tx_dma_restart(up, up->em485 || (up->capabilities & UART_CAP_RPM));
+		return;
+	}
+#endif
+	dw8250_restore_pending(up);
+}
+
+static void dw8250_restore_work(struct work_struct *work)
+{
+	struct dw8250_data *d = container_of(to_delayed_work(work), struct dw8250_data,
+					       restore_work);
+	struct uart_8250_dma *dma = &d->data.dma;
+	struct uart_8250_port *up = READ_ONCE(d->data.uport);
+
+	if (IS_ERR_OR_NULL(up) || !up->port.state)
+		return;
+
+	PM_RUNTIME_ACQUIRE(d->dev, pm);
+	if (PM_RUNTIME_ACQUIRE_ERR(&pm))
+		return;
+
+	/* Shutdown cancels this work synchronously under the tty mutex. */
+	scoped_guard(mutex_try, &up->port.state->port.mutex) {
+		bool dma_active;
+
+		scoped_guard(uart_port_lock_irq, &up->port) {
+			if ((up->port.flags & UPF_DEAD) ||
+			    up->port.private_data != &d->data)
+				return;
+			if ((!dma->divisor_pending && !d->lcr_pending) ||
+			    dma->setting_termios ||
+			    (dma->termios_pending && dma->tx_state != UART8250_TX_PAUSED)) {
+				dw8250_rx_recovered(up);
+				return;
+			}
+
+			dma_active = dw8250_dma_active(up);
+			/* Defer even a flush of paused DMA until loopback is off. */
+			if (dma_active) {
+				dma->setting_termios = true;
+				/* Keep backup-timer PIO out of loopback while waiting for BUSY. */
+				if (serial8250_clear_THRI(up))
+					serial8250_tx_dma_defer(dma);
+			}
+			dw8250_restore(up, true);
+			if (!dma_active && !dma->divisor_pending && !d->lcr_pending &&
+			    !d->dlab_stuck && !up->tx_shutdown &&
+			    tty_port_initialized(&up->port.state->port) &&
+			    serial8250_tx_ready(&up->port))
+				up->port.ops->start_tx(&up->port);
+		}
+		if (dma_active)
+			serial8250_end_termios(up);
+		return;
+	}
+
+	guard(uart_port_lock_irq)(&up->port);
+	/* Wait for the sleepable path instead of polling BUSY with IRQs off. */
+	if ((up->port.flags & UPF_DEAD) || up->port.private_data != &d->data)
+		return;
+	if (!up->tx_shutdown && (dma->divisor_pending || d->lcr_pending))
+		dw8250_queue_restore(d);
 }
 
 /*
@@ -265,16 +510,24 @@ static void dw8250_check_lcr(struct uart_port *p, unsigned int offset, u32 value
 	lcr = serial_port_in(p, UART_LCR);
 
 	/* Make sure LCR write wasn't ignored */
-	if ((value & ~UART_LCR_SPAR) == (lcr & ~UART_LCR_SPAR))
+	if ((value & ~UART_LCR_SPAR) == (lcr & ~UART_LCR_SPAR)) {
+		if (d->dlab_stuck && !d->in_idle && !(lcr & UART_LCR_DLAB))
+			d->dlab_stuck = false;
 		return;
+	}
 
 	if (d->in_idle)
 		goto write_err;
 
-	ret = dw8250_idle_enter(p);
+	ret = dw8250_idle_enter(p, false);
 	if (ret < 0) {
-		if (value == up->lcr && serial8250_tx_dma_running(up))
+		if (value == up->lcr && (serial8250_rx_dma_recovering(up) ||
+					 serial8250_tx_dma_running(up))) {
 			d->lcr_pending = true;
+			if (up->dma && up->dma->tx_state == UART8250_TX_PAUSED &&
+			    !up->tx_shutdown)
+				dw8250_queue_restore(d);
+		}
 		goto write_err;
 	}
 
@@ -299,6 +552,28 @@ static bool dw8250_can_skip_reg_write(struct uart_port *p, unsigned int offset,
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
 	u32 lcr;
 
+	/*
+	 * Do not let a flow-control update end loopback or unmask RX.
+	 * idle_exit() writes the latest MCR and IER when the wait ends.
+	 */
+	if (d->waiting_rx) {
+		if (offset == UART_MCR) {
+			/* The hardware LOOP bit is temporary during this wait. */
+			d->idle_mcr = (value & ~UART_MCR_LOOP) |
+				      (d->idle_mcr & UART_MCR_LOOP);
+			return true;
+		}
+		if (offset == UART_IER)
+			return true;
+	}
+
+	if (d->dlab_stuck && (offset == UART_TX || offset == UART_IER)) {
+		/* A later LCR write may already have restored the normal bank. */
+		if (serial_port_in(p, UART_LCR) & UART_LCR_DLAB)
+			return true;
+		d->dlab_stuck = false;
+	}
+
 	if (offset != UART_LCR || d->uart_16550_compatible)
 		return false;
 
@@ -431,9 +706,9 @@ static void dw8250_quirk_ier_kick(struct uart_port *p)
 	if (!(lsr & UART_LSR_THRE))
 		return;
 
-	serial_port_out(p, UART_IER, up->ier | UART_IER_THRI);
+	serial8250_out_IER(up, up->ier | UART_IER_THRI);
 	serial_port_in(p, UART_LCR);		/* safe, no side-effects */
-	serial_port_out(p, UART_IER, up->ier);
+	serial8250_out_IER(up, up->ier);
 }
 
 static int dw8250_handle_irq(struct uart_port *p)
@@ -470,6 +745,9 @@ static int dw8250_handle_irq(struct uart_port *p)
 
 	d->no_int_count = 0;
 
+	if (d->waiting_rx || (up->dma && up->dma->shutting_down))
+		return 1;
+
 	/*
 	 * There are ways to get Designware-based UARTs into a state where
 	 * they are asserting UART_IIR_RX_TIMEOUT but there is no actual
@@ -477,10 +755,11 @@ static int dw8250_handle_irq(struct uart_port *p)
 	 * read.  If we don't do this then the "RX TIMEOUT" interrupt will
 	 * fire forever.
 	 *
-	 * This problem has only been observed so far when not in DMA mode
-	 * so we limit the workaround only to non-DMA mode.
+	 * Only read the FIFO when DMA no longer owns it, including PIO fallback
+	 * after a DMA error.
 	 */
-	if (!(quirks & DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ) && !up->dma && rx_timeout) {
+	if (!(quirks & DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ) &&
+	    !serial8250_rx_dma_running(up) && rx_timeout) {
 		status = serial_lsr_in(up);
 
 		/*
@@ -494,16 +773,6 @@ static int dw8250_handle_irq(struct uart_port *p)
 			serial_port_in(p, d->data.srbr);
 	}
 
-	/* Manually stop the Rx DMA transfer when acting as flow controller */
-	if (quirks & DW_UART_QUIRK_IS_DMA_FC && up->dma && up->dma->rx_running && rx_timeout) {
-		status = serial_lsr_in(up);
-
-		if (status & (UART_LSR_DR | UART_LSR_BI)) {
-			dw8250_writel_ext(p, RZN1_UART_RDMACR, 0);
-			dw8250_writel_ext(p, DW_UART_DMASA, 1);
-		}
-	}
-
 	serial8250_handle_irq_locked(p, iir);
 
 	return 1;
@@ -544,9 +813,11 @@ static void dw8250_set_termios(struct uart_port *p, struct ktermios *termios,
 static void dw8250_set_ldisc(struct uart_port *p, struct ktermios *termios)
 {
 	struct uart_8250_port *up = up_to_u8250p(p);
-	unsigned int mcr = serial_port_in(p, UART_MCR);
 
 	if (up->capabilities & UART_CAP_IRDA) {
+		guard(uart_port_lock_irqsave)(p);
+		unsigned int mcr = serial_port_in(p, UART_MCR);
+
 		if (termios->c_line == N_IRDA)
 			mcr |= DW_UART_MCR_SIRE;
 		else
@@ -623,6 +894,13 @@ static void dw8250_prepare_rx_dma(struct uart_8250_port *p)
 	dw8250_writel_ext(up, RZN1_UART_RDMACR, val);
 }
 
+/* Stop requests from the UART when it acts as the DMA flow controller. */
+static void dw8250_finish_rx_dma(struct uart_8250_port *p)
+{
+	dw8250_writel_ext(&p->port, RZN1_UART_RDMACR, 0);
+	dw8250_writel_ext(&p->port, DW_UART_DMASA, 1);
+}
+
 static int dw8250_ier_mask_startup(struct uart_port *p)
 {
 	struct dw8250_data *d = to_dw8250_data(p->private_data);
@@ -674,6 +952,7 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		data->data.dma.rxconf.device_fc = 1;
 		data->data.dma.prepare_tx_dma = dw8250_prepare_tx_dma;
 		data->data.dma.prepare_rx_dma = dw8250_prepare_rx_dma;
+		data->data.dma.finish_rx_dma = dw8250_finish_rx_dma;
 	}
 	if (quirks & DW_UART_QUIRK_APMC0D08) {
 		p->iotype = UPIO_MEM32;
@@ -681,8 +960,10 @@ static void dw8250_quirks(struct uart_port *p, struct dw8250_data *data)
 		p->serial_in = dw8250_serial_in32;
 		data->uart_16550_compatible = true;
 	}
-	if (data->pdata->ier_mask)
+	if (data->pdata->ier_mask) {
+		data->data.dma.rx_ier_mask = data->pdata->ier_mask;
 		p->startup = dw8250_ier_mask_startup;
+	}
 }
 
 static void dw8250_reset_control_assert(void *data)
@@ -694,7 +975,13 @@ static void dw8250_shutdown(struct uart_port *port)
 {
 	struct dw8250_data *d = to_dw8250_data(port->private_data);
 
+	/* tx_shutdown prevents the DMA callbacks from queuing another replay. */
+	cancel_delayed_work_sync(&d->restore_work);
+	d->restore_delay = 0;
 	serial8250_do_shutdown(port);
+	d->data.dma.divisor_pending = false;
+	d->lcr_pending = false;
+	d->dlab_stuck = false;
 	d->no_int_count = 0;
 }
 
@@ -789,7 +1076,7 @@ static int dw8250_sunxi_setup(struct uart_port *p)
 
 static int dw8250_probe(struct platform_device *pdev)
 {
-	struct uart_8250_port uart = {}, *up = &uart;
+	struct uart_8250_port uart = {}, *up = &uart, *uport;
 	struct uart_port *p = &up->port;
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
@@ -813,6 +1100,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data)
 		return -ENOMEM;
 
+	data->dev = dev;
 	p->private_data = &data->data;
 
 	p->mapbase = regs->start;
@@ -907,19 +1195,20 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	data->uart_16550_compatible = device_property_read_bool(dev, "snps,uart-16550-compatible");
 
+	INIT_DELAYED_WORK(&data->restore_work, dw8250_restore_work);
+	p->shutdown = dw8250_shutdown;
+	data->data.dma.rx_recovered = dw8250_rx_recovered;
+	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	data->pdata = device_get_match_data(p->dev);
 	if (data->pdata)
 		dw8250_quirks(p, data);
 
 	/* If the Busy Functionality is not implemented, don't handle it */
-	if (data->uart_16550_compatible) {
+	if (data->uart_16550_compatible)
 		p->handle_irq = NULL;
-	} else if (data->pdata) {
+	else if (data->pdata)
 		p->handle_irq = dw8250_handle_irq;
-		p->shutdown = dw8250_shutdown;
-	}
 
-	data->data.dma.finish_tx_dma = dw8250_restore_pending;
 	dw8250_setup_dma_filter(p, data);
 
 	if (data->pdata && data->pdata->setup)
@@ -938,11 +1227,21 @@ static int dw8250_probe(struct platform_device *pdev)
 	guard(pm_runtime_noresume)(dev);
 	pm_runtime_enable(dev);
 
-	data->data.uport = serial8250_register_8250_port(up);
-	if (IS_ERR(data->data.uport))
+	uport = serial8250_register_8250_port(up);
+	if (IS_ERR(uport)) {
 		pm_runtime_disable(dev);
+		return PTR_ERR(uport);
+	}
 
-	return PTR_ERR_OR_ZERO(data->data.uport);
+	scoped_guard(uart_port_lock_irqsave, &uport->port) {
+		WRITE_ONCE(data->data.uport, uport);
+		if (uport->port.private_data == &data->data &&
+		    !uport->tx_shutdown &&
+		    (data->data.dma.divisor_pending || data->lcr_pending))
+			dw8250_queue_restore(data);
+	}
+
+	return 0;
 }
 
 static void dw8250_remove(struct platform_device *pdev)
@@ -952,6 +1251,7 @@ static void dw8250_remove(struct platform_device *pdev)
 
 	pm_runtime_get_sync(dev);
 
+	disable_delayed_work_sync(&data->restore_work);
 	serial8250_unregister_port(data->data.uport);
 
 	pm_runtime_disable(dev);

-- 
2.53.0

