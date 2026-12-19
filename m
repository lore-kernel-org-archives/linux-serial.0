Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720115;
	b=ydykW5n6fGgkNVCI+XD0BdVqGcx9GlvIPOdYBFdPmqEGIqV/B3sXTO0NcKFX6ymzE93K
	 4rZIaH2ww9qASd3RCSNiii9S0PBupLasRpcV8G2/bv0s44UkhUjGswcj5a6AdTftkhtnl
	 K0MnK1U99lgqYMYh9SDxngtFbI0J1CbRoGlhAZRAPea7lVn6d74ng8IXYuGM0DczkICMz
	 J+MOcKem1CoRhBnM2Oj0VLt3Q3kUa1i04wxBcdcXpolu2RdzMsp9aXc/83MqYwhaNKUzu
	 vlb5efpfuF7b3vnvH1iMCsEKPxYCm6Upo4kfk2tCtKpFgxUcYj5hPOn0B9Po7W28A5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=hgcEgXLP+q2iLiChDJS6LIYnWRcz4A0x85BkE7djfcQTNGgz6veKXYnkLwfCDvhepe9d
	 fXSMUs8jcjpmZFwkCM1mtNCDxV+q0k81hQSyzjlcwrnYPkUhWnB2MPKZ/p/G08PeAQ393
	 Y1nTO2EW0eql+t/DwbbDrBpqTN2vPS1345HgCn7a/BEwl3VrRrATUr0yTfzxql/IQEUQ+
	 hGjM0kLDTz2ccVNAWqlF8LajSbkD1f0AirTbkG6rMjUL9O8+gQhZqLzvQkjnUwv+gRAPb
	 TY0+we9zBL4gYoysr4tNvanjXXPGsQPx9QGEh+qN5qYp4tBaVRaMQ8RQXlmII/bgSFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A489606A698
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 22:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A489606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OeE7+Yf
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4e4a4d77e5bso1127647b6e.0
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 14:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720114; x=1798324914; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=0OeE7+YfRGwy9dzSOEi+PQ/tYUfuIq8CWewIU9Y3AAxcxwIdv6mXvcG1r07W6/hKqJ
         etOPQWVLUJQgHsI7Efji3i6D/fHb47RdNrPnhfF/BLGDQRikhxCE2DpuDxXrfY4HZDBw
         XjgCnT5PgtR2nWz3Wf1+d8CsCx+KubCbpxs0vFgpzmB3Dg1QuZ3JVnupMGM2/6xCEbj3
         hEMoJoPrdKKi/XIhE1cUd/UtrruFc6R/esVM9pqUAiuTK+nvnEAq9Xcmt3yovrO8JVDO
         sMKa1a/L/OMdt2S6J4XZx6+j0Uh+20pzZaJLy/WVxoIVjpDHc0JN4FX7cGX4JoUZFqE2
         y3zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720114; x=1798324914;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=r0JejZzWFus6FsGvA1YivYRBmYLiEE2K7QI+six76qij+zEZO0rPiglS3XAWR+bO98
         Oq7GgIjm1nkjB7hHAi8/cP4cfe3k0ZOETiMeZWCSMy6AJTiz90aH3wa4T2xIA5M5g3I6
         bg3INTr6s0XmH3Ru9kzoUBSaUghHT9pvhfUX8J8scvOELWZjTNunkewDwEw2iLYVyaBx
         QLP71baHDd5QYay+XfRR/4FxWfkX0Iik4W1oKpHqYty0JZZnoHovzBV+YOqztpf/6h6S
         CPmRWrxm9aLPwA/ww/WgP7bikI5APTeipA5HHM9EqeChn2GarbKpLQFSOESSk/yvktOo
         mXew==
X-Forwarded-Encrypted: i=1; AL+hErEoK0c12CM77wOb564dw4YSGr2+jD2B5X+jGuItSc54d6udNMGDL9OL7cN3vj2eN1beP7iGScBgZgZEfmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPzLSgL37fsP5gMq3bUiLbQRf0rrVj7uxkRj/0KulKksvKIyuS
	6Wfcrum+hDYEkbWd692ci/ID5dLJ05Ub4KhNBO2NeHX+hAyAU+nIYnBo
X-Gm-Gg: AZFdTZcDGubg2dbxLgeqB162NNdYUN5z/Fzafsg3uVUd0+qbX7dQZ01qihxzuCZ62e1
	5ebmiwIR0s6h9YYlpXxdOQquFXDftMXVrevLnodoYVq+4F4gIyrwqnmHTq7hny39bUjmtTxjkEf
	P/Tsnev4/Ujn6pyUm3DaHMqcWnjzhP/ofCTN8bwXEnkgEb+631Omrx8VFww2aSoTsrkS4OgTGzm
	tBt8UlV4ySfJZuePoidEIMAWrK1+hmTvmJ1rqwBJMsUyXVXDFERqw9FTLBvb1Ab/nLx9YmCWjbc
	ODwVotFKeCQnEu2MEzWp6g1M+jMLWidAuHuv8aP6k2MD2nloHJmY2bOe5cSVSt51NY0L37INCr9
	bjNxmiJ6tDNkXWb4s6vLi9NO8TILxvngF3T+zbP3dbd935fD5dSAD1eylNp+r5PPPAMsmnxMh8+
	iHLh/mPp+TElrUfeBOS3C+pU+QybAHKoSWsdFqZUWAZ6Oeih7Vev6O7aCinYDtUr8wDxPrHEzqE
	J8I7aVAL2WSGQIfANIONDLavY+xeLMjnM84zUzd5De7pUdqNR78PFcwaBQ+O9cVnvdouLphqm1u
	c8nJc1L9b0bjwsE9chwVytUbVwlCJJrrGgiCVfwSeLJCAAvzPc0+sviBJ6NkU3+QzoUntOXG+ij
	i+YxDNuLMVZcs7Mep/vBy7bYgYHcemXPNAK6q//JBYUxcC3IBs5C6xlQhm7XaKd3wqxkiR1BHdk
	rgegUwETHJKieY3ec1g3fykt3BFnQuFaWJ3e6grJ/acIOOpTm953/hFy6kINfUzplJz4Wg7d/G5
	+HT
X-Received: by 2002:a05:6808:c12c:b0:4ea:935e:43d6 with SMTP id 5614622812f47-584cda88588mr3130273b6e.45.1797720114501;
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:38 -0700
Subject: [PATCH v5 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-7-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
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
Cc: Michal Simek <michal.simek@amd.com>
Cc: Soren Brinkmann <soren.brinkmann@xilinx.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

