Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214658;
	b=EnZzFtsmBjQ7ykqDfEplSH2U6Q+T8Ja4f9Mdu1ipXGbCX2CL3JhcfCZ0uK1bHC2zHEVL
	 BI826zXauSICO6TifozTK87y5nEUnICG50PRJuohNxVGaQ0IkRnpV8T19c0oD3Wx6BfBE
	 U4uh2qC3rmT93OmVcrSoRF3NI7K5d1MFdojTkk3+v1vyrswb63E+j0pX8ZUKS1yKDbFRn
	 gFY9MX9A/u9gDthuWIP68wKNE78mCBvV13wendyd0K6eoWOWvXT+txQH1o0dA/tfz/4NI
	 Ru3UOM7H+025Q4Y+nsV3MB6REVJbJBsH2ZfJ+rm/pEl8Vn/qXQAN11ADBPip1JcVXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
	b=NTTY4PaL9xUJzYjxtrFOwDBou+3lQX9E/cu87df/lkOcOCDkKWTohLdZRBalXb4nXLQV
	 Jp9kQ3IxMu3ISXJAKezoMmrzpWTA8l08mZjlz+0Zt85DD0WvyY2W/XzznwrOFoVwusNOZ
	 v/0yeX4YPg7WrBIA2GIuAZgiQ0zY6XE0tjmUqP0W46dNBxdogoauTSxI/Y9UCD2Tbs+Bv
	 ynz5y0qQfCGiMrku/FeAREOHPJcY3enr3c4120P2tUiwt9KHk5BIVPqWWagIoEjpUCBDW
	 MYGAgTX9rCsRznuaUQENCb33D5I3uHb8u34KxdiTtILIhBNi3dldqYRkWccWVrj0a9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ra/smbTR";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E96606A32F
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 02:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ra/smbTR
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4b28d9537bcso1825414b6e.0
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 18:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214657; x=1797819457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=Ra/smbTRVSdwuH5wzqLOunLbaN16bldE8CmbDUFohebbZWEOzDYZHUcC9c5dTc32l0
         cycWLw4y00mzz6+83I7a7GLf3pWJfw7yc1in8VS0X1aSh/nG+BPwzB5rxkfJ1QjaHtXx
         byxmopOsv0xxOPUqVCLLK7N3/9D0SdJpnRML+TiZ1Qi3MFk99KkAObwiHTAkSCMrUkn8
         a0chcJ6q6pVwE3eP9sGGipvFce+oE3S31VbEw/b+D6RmGUmkD9U53HZRY5jUwmi93MBm
         YgzM0ASp3l8Gjs3pPKInm06/A/7FyN72hsUdlEAxkZ3Lh2AzI7e+rGEb3RMzO5T/Eg6S
         tuoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214657; x=1797819457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uy2hFT1bUwMu3BDIWdLgPspObNwv+NNEpGxeIvhNh64=;
        b=how+gGY1eQV0qZUOK5Qdm6epCiLGULFI0+LtaNgzOqnyQPajHuk3CmZ8TNqJkd+dPu
         zLScC6kYxoNvncGsXUfbY8LyfPyIZwYjcNv6xCdCIZbWXmxKKiqs6nPiWtu+KqG5VUe6
         FY2sjYzcRZrmT2/7hdQ9pw1x/MfrgLVpp0QfUrDzwleT4ZNjx6o9Jjb4yDxiYpwf99Kb
         VIat24tgcoEgeM3k722aiVsta6YaSAGt2OT9V73bF+BoRP/UoYl05g3mBIVCN0WQX0jJ
         pJ7LArQUhbVrcihvwLPHrcPAN76jSW+veQGuU1dR5cJ0sxkmYtNZb9XBqJ50RK3KIPL+
         dmAg==
X-Forwarded-Encrypted: i=1; AL+hErEyXsayxDKz0CdvCn38+ZszM3LwrePQkmOylLfFULmOR0rHWuNN5mInUH7kTnVJ8xLqUOv7BIKU0aiVca8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y5dGZUX41zzvLM/F4wuwdhe8EjhyFAc/EmycWHAIK6FH8LKfg
	ZIHodDr/9SxXn8V9M0kZW7zEgdmTlNEIty4k/N99F+A5QdIETREaH83w
X-Gm-Gg: AZFdTZeezIFzcdHHiTTjsW8bU+a9KtZ2cM8ovi6y0H8W3E8wWUy/Kvdjt3Zs5qzJz9b
	P2NmpK07MVeEAKAjUKlyxwxsKUtraBXRZ6LwNTLeMq92kn+dpqPukuIlmSCKBDPcxTw2nFf+oPD
	/H3ICzOrI4Y7mE5HYhCQaf1ayWONn5qttldQDeWBHMSKUGcY1a5w9RfWEUWJXVQDTAmO+2UfU/u
	4QDeZE8xW45l1yZDGdNYwD0JtUq6ke2rziS5mN5voLSUhTjSYwj0fOoVKeBDWMs1wVL3luYEwsv
	n+ud583V+7eBVpVPnb9US4WGNwkHvzMZ4Ijocn4T6O/2f6Hgsb2Prpj7X1Pw8g+z+ZNXTaM+t4A
	f6uKKhqXK3ho7f6eq+T+ZM+ifuiKQ+VqpvzYBrI383Ky7EgdagBkaoj6oozWywy20tYDVYoxv+Z
	SBsLV4vjHfqCw7XGcADsIhpSwIKGpy8oqSP14mayL3CMJOUBz8JfdprEAXslMAayin9Ike9nYXf
	BFqiOq0S2mRUESkfi/W6A0d32dcjE5SMVwxIkZiONdlsmucrIdBwDCjoBxlsiBRO4f+RZlnwUHm
	5jnEm1Zq/9UmeTYnMr/mk+oWGbskkCR0sFz5xHG+MPR9a7/5CMyW8alLmfsFRb5ltkysHJS6/vO
	1po39mV4G0Xpq/w+I/nhG/pU2TMqr+OQphfaTeoWYs4bpj6FLB0BB3I6zw6+GPkiqKI/leHYnq4
	iVAJGZAQjej2Jj4YyGddriJpcnEKmkPZp1Gze7V8qgUUyS1Utzu9e0Sg/9Tu4xxdGR2vJHqYI6Q
	Yc=
X-Received: by 2002:a05:6808:660e:b0:56a:dc07:f21a with SMTP id 5614622812f47-57fe1d85469mr6550155b6e.30.1797214656733;
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:06 -0700
Subject: [PATCH v3 07/19] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-7-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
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

