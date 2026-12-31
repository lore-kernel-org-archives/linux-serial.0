Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678453;
	b=seaRJKYygfcU6TytImJ+NpsGRcUxFzV4yGl6emgSPsLp1wv8b9O0eiYWOzzXZ288d9m8
	 1j/P0PoMxiR9IzzczTGptcGTpOGQooZofBP907jph0vLS+iQWtCft6djqAnsbJPjHtnhg
	 agPgx6lcpLbq4yQG6TFUttzG9VYQRlJ28cIeg1a4hy1JtR565vNqViTDCNayDhLsG5Xn8
	 0103scaWJbwvLUzQtYB4+r+tOV4rpTKv3w/UCuUWPZHSRb2u+DTCDL+qDujmFIyE4BkuC
	 kmFGbqkVKQFOEovU4appdR0xw/7PsmOCCZjYRkas7vtcNRRtqGyeoQwfDF8MmDfmcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
	b=DjYIkl9fXGfWW/zIQBuS0YEOW/d43L51MSgrOdkGeaQ3e+CHKDGyiSxt8+o3aO+GAian
	 1c9XaJvzTzcHDnqqtcBBt2ZfFWXGYheyuf5Z/ExZyAU8//YuCAhb/NA6ctDEaBXTmlUN+
	 VLg/5U/1OCXCLCi/EgWpiU/FTzS/mhs7GIJKsF0+8RbBtYMcMYEqY2zUSaXrQRlUMBZ+6
	 WQMnPSreFduB5SlT4ocHdjUp/Wu9Qp04Iqe++d0LdjblDQdOIfptCHZLA3q79Xwh/8F+X
	 fp8igoULNbS1aHcywMJuTe0/KV5dZHEFgNTt2bsq4KvVc2e9RiXroFwGTJxLq+6W/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSGqnSt6;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FB7606A6B3
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 00:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FB7606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSGqnSt6
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso4035325b6e.0
        for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 16:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678451; x=1799283251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=WSGqnSt65N4TxB/maE26lsqRTpi3++gFQcU05TPEovj/43N7R7iE0Oyx5dUilf2rlh
         oIHOCW0yE1FEMVlTijJCa5yuY+QzVSmsfZotEfj84cC7vt4XM7N2PPogbM2u5nceaFgD
         /p5cazpilr9G8Ew1B8xm+hJeARHc9SbE9yMXggpmKAEDcu5IdvYYOmYnly6V9Xu6fyKw
         Q+15y/rRCuraiUzp2j32F1iTgU1EPJaWYwbPXthgidytnZfHu59lOEqcV9GOLzQ7JeFt
         cThNvqQTGL343QM+uQ98X7Q7at88UTqkAFF50kSdYFw663+enmZGwyaUa41ATCpuyBiY
         Hi8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678451; x=1799283251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=OAKmp6by/bM1bhrX9UNhS65LvfVL1sWU7pqDEGAkYDykIaktOabWUTJLU7JQ/+dwB8
         QtKCE4LvmmeXTK84/MHWJ5Gu9C5qNlSlVgEymbejGU7aBFfm+3m5x86x40v6NNR+XmF6
         WruTJIhreqD+k+fdsPWiTQw/GfSNShp7o/TGWOhcu06wtuNyPJKse8Ml3iCebUP5I50M
         rl8AEL/ojAED/rxnNYBeAkKxnxzkyrtrkM/5ulIwLLFK+gqaydjhDH8yH0ZJWctFck+D
         1LD3Tb2Fv61lDu1aQEYiV7HCkie8/pkWV1B3oBKIbtx9U7XhkJolYPyj7+CxqbwELejx
         vdvA==
X-Forwarded-Encrypted: i=1; AL+hErFPatmgOiFDvGMBVEGB4gK8mbsA24cVptzt+soWYq7UX9V+TItOEtNKCjs8o8OLjOJI7vR5j7kS/tr+o6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOT+5p/SqXqF5a5/tSQ2EgBf5yFI8dIhvX2eOpDvcIP00Y0vCx
	InfSg5Q3awK1Pmah6i/Ttna1+Y4+Dz6S5su/OFyuzvzyDW4sY3ShKA8Q
X-Gm-Gg: AZFdTZf+dmi4FOZt2+ljkZxvlx9HDWAfxPqVWhisPOCMzUqgJx7ThwyG4rr7ChDm1io
	ZQvC/KvhQnvH3a9LP0x416FIE6e7HKnjputlMeRhyKmQRwcjGzp297FqOYTZCllgDCKP6dsHE7F
	5xa2O7qhv0GRdlGmAJzJZ0SpJTd04ysmsHOC2cvtNWtc6lzHOjit+mRLOUVZBDQ0A7m3oX3JyQs
	530bBNAn0nyO4x21kyQsVi7SxEN7k/Z91n57/H6ZaYusaowp1iLn+/QqdA/bmktDCGhckVbwnGj
	MPier4YNnMoUoSn2t+o3F+5FhMslRynZMmWDp4FaZm6zZitrWjLA76Aux4sPTlqVJhi4GWdyXtA
	PN9oNA63aQ8NRirpZNEjKKjqkL9Mk0OfpvdZOdWdu0K1+d9vnPlZVE+bnGUa6iDHqwuSCTZm6u/
	Db8PElGIZ7WV7ncSJFwixQGtmBIXsHqR5WIepKzfI/eQWQZENHmzMKT2cWezDBstEIwHXe+evio
	m9bDH/N106E3cwqA1SuddG6Q4DZoDavF7QG4oCuAwkMIqBGDMiHYH3N/7DKPdVDP0vWmbSZruxi
	S2y4UWOlC72NibiFU91f4oMCzukPuMA/mbbYznPemEbzOvIk9cm+KjxSwl0FTGt5lvSK0dZ1vI9
	UEIobQxpIivppj0PcxyOcGAQIrjn111T3yB6L2b+3EuGZTKj/fFAyt2uAg+Bz5aztf5XkNG9wIQ
	cs5CLtKgDTlZRh/rR7tBaNhEVV8V7fCZXFSbIc66CqR1G5w2jO+cKy0yUKEA0LlhMj/7vS9S2Dc
	7s=
X-Received: by 2002:a05:6808:1902:b0:573:fc:19af with SMTP id 5614622812f47-5899d7b2705mr25101201b6e.14.1798678451584;
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:34 -0700
Subject: [PATCH v7 07/25] serial: xilinx_uartps: Do not reset FIFOs after
 an unprepared clock change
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-7-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-serial@vger.kernel.org
X-Mailer: b4 0.17-dev

A veto before the UART disables TX and RX still delivers ABORT to its
notifier. Resetting the FIFOs then can discard queued characters even
though neither the port nor its clock changed.

Record the change after checking the baud rate, and only reset for an
abort that matches it. A provider reparent still updates the divisors,
but does not restart I/O disabled for an enclosing clock change.

Fixes: c4b0510cc157 ("tty: xuartps: Dynamically adjust to input frequency changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
---
 drivers/tty/serial/xilinx_uartps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/tty/serial/xilinx_uartps.c b/drivers/tty/serial/xilinx_uartps.c
index e8c4b1fa7658..723f38d2e6ce 100644
--- a/drivers/tty/serial/xilinx_uartps.c
+++ b/drivers/tty/serial/xilinx_uartps.c
@@ -191,6 +191,7 @@ MODULE_PARM_DESC(rx_timeout, "Rx timeout, 1-255");
  * @pclk:		APB clock
  * @baud:		Current baud rate
  * @clk_rate_change_nb:	Notifier block for clock changes
+ * @clk_guard:		Clock change for which TX and RX were disabled
  * @quirks:		Flags for RXBS support.
  * @cts_override:	Modem control state override
  * @gpiod_rts:		Pointer to the gpio descriptor
@@ -204,6 +205,7 @@ struct cdns_uart {
 	struct clk		*pclk;
 	unsigned int		baud;
 	struct notifier_block	clk_rate_change_nb;
+	struct clk_notifier_guard clk_guard;
 	u32			quirks;
 	bool cts_override;
 	struct gpio_desc	*gpiod_rts;
@@ -608,6 +610,12 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 	struct cdns_uart *cdns_uart = to_cdns_uart(nb);
 	unsigned long flags;
 
+	if (event == ABORT_RATE_CHANGE &&
+	    !clk_notifier_complete(&cdns_uart->clk_guard, ndata))
+		return NOTIFY_DONE;
+	if (event == POST_RATE_CHANGE)
+		clk_notifier_complete(&cdns_uart->clk_guard, ndata);
+
 	port = cdns_uart->port;
 	if (port->suspended)
 		return NOTIFY_OK;
@@ -628,6 +636,9 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 			return NOTIFY_BAD;
 		}
 
+		if (!clk_notifier_prepare(&cdns_uart->clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		uart_port_lock_irqsave(cdns_uart->port, &flags);
 
 		/* Disable the TX and RX to set baud rate */
@@ -652,6 +663,11 @@ static int cdns_uart_clk_notifier_cb(struct notifier_block *nb,
 
 		cdns_uart->baud = cdns_uart_set_baud_rate(cdns_uart->port,
 				cdns_uart->baud);
+		/* A provider reparent must not restart an enclosing change's I/O. */
+		if (clk_notifier_is_prepared(&cdns_uart->clk_guard, ndata)) {
+			uart_port_unlock_irqrestore(cdns_uart->port, flags);
+			return NOTIFY_OK;
+		}
 		fallthrough;
 	case ABORT_RATE_CHANGE:
 		if (!locked)

-- 
2.53.0

