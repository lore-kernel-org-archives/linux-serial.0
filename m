Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383560;
	b=Mzz61XmAOCDTHAySFqcp5eTQ7Z/SBov4NzBqZApyMWTNCBXUjhsTdiHekEt9Un/S5twK
	 zhkt9a+Y/HbqJh5jTL61xPHYmS0/2gfoHH6ANFzVSuzaX0IXVhFO2F6EO6rRFFPgLO3eW
	 g7gFLUIiJ4wlVsCpPLU2iV7+JbdwzXzHVZFqrTRa41WYZk/fQZDk5k94XVDqzWQMK2CfM
	 kI1GVEzKSPcCPIm4T859r9mPNg7YbrDIbkPit65nRqGdsUGWRyD9mhp3kJMrPlINUf8L0
	 3y6PFgWQZGvdpA3u+mjfGpQuYz/ueaMRnA+6OdahVsDdXFjxDTPRPbO0fsOC4pUjOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=UG8vb0h9B+eTnJ2pB2woB53T6PYSBspk7APcqc2xCXbqbFllF2dFZ0qQ429eZ8j+SXQj
	 L2EDtU1zSFyC799IklXQidXa8eEhDc1ej2fr99g/sRfbjz1gvLnhHFAjQhI4cWme5olAP
	 BhHTIvSf4DhZo8tUHmLiz4CVsvPbsiZdOQgjhaO7al2M3vxSVCKQBbeHhQwzVIYxrWRpy
	 Njs93pjfOpZVydhZdnBtZ/0QuHsp9BygdQSnTlRuQcEtpJkl14bOAhlSQry2VPfcF5SFt
	 c1VxUxGtBYlcPG2VCOUjikymKeK3rBX91zyVviuc3PaDlKhL9sFAJJ9A6WIp2r/Yy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00394606A32D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00394606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmwudKIv
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so732342fac.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 17:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383559; x=1797988359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=kmwudKIvXZu6BCX21sAvRv/JkaCU12L7CZh370ghDe7l41RugUNCbCR7+ej6Odpv4/
         IuRARFblSQtOP90J+pq4GcbXKXjl449ZfadVo8gpdObm9ilt1KbXwc63RWQAtrv1ILlU
         w4EwdRj3zmEWYFoMzeyRO2jfwlv4NtfIfDXGCSGnmOVMoUzAYUrrVyD0nM6bjsUifv38
         qqLRlqAktjy7zMxRNFXbQ1kEwMcguYOv91ymXWPoeLaXV+DuEPofxTX7HjYNY61CL1gg
         hlM062OtoT2K6GQXRa4BO2nJb39Ri2EancNZRA+noM7ZBbZsZ0DZKjjyUh+GJssjIAIy
         918g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383559; x=1797988359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=H2s3hnlBJPyZ9npmeudELACCfeh9PKT7XgOq3TbIASSIWMixESIctx1uBISgQKnRKN
         Pgs+ZbT2vtdVw7nFrz0ETzaZT57U+BoQS6spta3wPQmKJBcjPJBuOTqisohwYL4uG+53
         7LUgRfXpHytTBJJwnZJRNQ0vdZE6qk8xik6ksphRFkKDSBeRg3LWl24/nCS4w2ufsFz0
         BSg4YdkrcwkV1Pgto9ll58vfTiSRTiOBzz2vYgD4CsuYk3hQqj1Hv75+0zHr+IWpTC1e
         9k409n+J4sFY04pfQ/ZrjlOyscMsq1lRi4R6CuYxS2d8hEYRRE3pzr6t7yT9wbtgPWFo
         Qw6g==
X-Forwarded-Encrypted: i=1; AL+hErEdRGmR+ja197qZj4QEQ5HXwPa0EOrO97zsyji0HE45UvOg5KxWi66JFJ2xE9ZLTtTAAFNltIxWMna+3AI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7da8WXVQzvQDBNyADr7XY0wTbR0ZusFr3yRQzlh6wTMUBoIT6
	MsrsACNRwQlodUuc0HUPNWbyRwu9uYXJm908aist1Q8XBw3iea07Trbe
X-Gm-Gg: AZFdTZfIRLz2wCkoJOyeZzA3Ax/05eDlpvRgdR55Sfb94VDW9cm4kU+5nvkapfIcuKC
	tFJK9Py1MHBkSCzaKRRHDo6jU1yzCg9bhst2zih/0X7akLXZBg9enIPdux8wjgTMtYrqjEEq/8w
	PuhUhoJqJfLnPjAVCYDMRU7aDxgrsGzezGmBVgyglTV57NOvFpt0rI33RdHD/HTD211EDaASIA1
	/6FF9Ja2esj72Od+khH6oyvObD4YjtEEMWuJDB8saP9vjfllodcPfXxbwUmXjyHdnMnkKcFNQHc
	lTYCsIzvZEz17dg8099rFrjuZlwc4YRtp+qcFCnCOcjjk6BGU5C7rx+LE/Q3xvZYUh6usbUVfEx
	Xco93WMla9265XHm5dAzKB0N8ucVh0LSoZT0AXHOe+ZWRtCmWgHV+qugqmWORMyx8YmWggOTNSq
	fGakd/H9ijbEUaZi/HHnCTatY/1jYSW9Tfr5PQKLcEYnt0MsXyt8pYTCGViJTYefYR/oXXvFNIZ
	dQsXvmYFVLHxZcADsb6wyoxroKM6efcJsfKZ0mAiLY16ptgeR6DoHtWUXIvUBhfFRvLPa1IGWtl
	aONH5xzIy2Qez1XnSjGMp13h/TkQgn5iGJsUuyxGs20HyFA7WfxSAkMCVB0TV6MZb/Up2orrNZu
	zAEDBAkNUU9C3Lv76qXEA6H6AX7rzd1s2DhE5EI0vTgNUew/lNGi99EDk7EYKQ3SzOxULqlq/9c
	Xm51PYBArDKbe768nooys4Y5rGf5o4VlAm3h25nGmTYWSEE3MDQn+jYVDHBjv2LF4+K3MVNdZrE
	Yg=
X-Received: by 2002:a05:6871:c301:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-5092264dfb0mr848783fac.25.1797383558931;
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:18 -0700
Subject: [PATCH v4 07/20] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-7-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

