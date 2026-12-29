Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506104;
	b=A1y0DzwxDmZRZWv/oOdxo6dpwC/cgYQJKGZjou8KbY1Bi8/cKO3dIMv3eHz88HBx8/8L
	 AdVlPWijuWa6J4KqxXzb7OGf5TLIGyMPUxMsCTf646TQWgEcvoE24jXsGYYAmMP8NSV/w
	 NVhoqpirEw02eK4qj88ZBd6ETQqY4/6JDng1RkBbR42U/DpImrHM2FBz8EzepSsSETQo2
	 o0Kh6At1LC/c34ANvVmemE3LX7SDrP9iKg53XhgnfsTa4NtgWuFb9KK/gbVQHDClqIRkN
	 rXxrX9OOGGcUvzBf/oUhN10VrNvxgd4CejX69RItjOSQWHlIt8ZfF9PSb/xtx7rq2SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
	b=4qVq1Qusye8AWtuBQOzOGQ7jzTuW9Z+G2xzXpDASeoPEDviUyyEtBcHfR07UAOthrCCp
	 1Xm4FiysmuluYacsHtDwwJ3/lyZrvFmgzqzey5y9Q73HtC8coGYGTY4a1NIq32mo0952c
	 9PVQuhSzxj56iRyAu11+Xm/FU9S/tkf5JmaJvHAXNLz9FTfmRK8Ia+EO/9GtPOjk92uYA
	 rhFwKlYVjza/1QQi1onxd6gjIDJdmyFC4ZnygH915mqU+2JXRcGuyo2+bTrOH8xvTzAKq
	 ZMPaz/kPzzEjLbYaN75CCN3R79BTyCOu8niOrfR5J6cpO/yG3ah6HzKPK7awhLoUKOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68103606A6B5
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 01:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68103606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzcFLxyI
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7576cea030fso412106eaf.1
        for <linux-serial@vger.kernel.org>; Mon, 28 Dec 2026 17:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506103; x=1799110903; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=WzcFLxyICQmOMADEP8y6E1wQo4YkdBQ8w13zb5oyQLsUbBr1v5Rql1XSca6oFr8iQS
         HkbRI5h3pcoaxwpbMgB5NCOX0qI1nsGWiqUfvg8p3lRXw7SMogqVVigKfJ3YZRXMFHit
         OAilAKwLkV8r99pkDUKxO5PW8wt3M6L6AhFNRh6n4+yIrrJ0bxNtfIH9dIuRv7FekOol
         HHKgkQCBorD413ZHuMunTRvepqlHViRNtvdJFvycBFAXnKtrI5+k16jr2AYKJca+aYAw
         qEy+mq3Ephpj90rEMFq2hDCkFyBYcgBLTjDUB5kdNjS7sd7qI3ZDTV7n9l3yZdzWiU0Q
         Xuyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506103; x=1799110903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV1iBn1jNDGMKPqDD3Mc0q81/jzpcEknFwwewvQrcrE=;
        b=i2Ya4R15b2vIEjSvXVWcSTd15BKd7LUGz1A1tYWN6zjyzU0LATUf65AaTwX97W9Uph
         jveyLUjQ3pGp4hIuQUbFfGcmmwAwkEblGdLlGe1EGhlzQMt8O9WcY54k3YEUY2akR9J/
         3RElFWg2IDSw72X07z1rPdJ/Y4V3tTA0u/MqM0J7SKXl3IzCIZx7O2CtKzBnnAKCzAgC
         PnNb21z2JuDw3NVeoBEHzKVrYnPQVOd2UAKiiy7lpeuUzQ+mk852ShXwScDNaTENWD+9
         r6E/568PJEPxiw/rYWDgtdzuSJuX8bzHGN9DzKNhEY2ZegtVLVmmm6RUbHHdb9RsfoT2
         6Nkg==
X-Forwarded-Encrypted: i=1; AL+hErGRzkB1f41jpfZ6ZlMlkyDy8SByf1E/Cq/k3Hd0Y9FD+yoP0iMxjJFy21fqePBho0Sr8AUDRzP3zkKczxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG3qLYGCo0rDgkOXSAJqu3KpD2UDZ3/VWWVq1zLm2IA6FPopq1
	lmyWRLEmXpceRm7aTyBGT5y2VWoSGO1A5D4ok+CCJR+fsdTUmtfKmHDg
X-Gm-Gg: AZFdTZfdpLiCSlletwQFrSif6q0g7OdpiqMSQBcu3c7FE+qeP/kz3/ohLy7fiH/18Ht
	smMW6nWV+ApuueNEB5n3d0hr/x+mOPTfENH9727sHqVuNZE/XRIYeC+zZnK2WoHtOdvz7UeMsvq
	X4mT0H+znXcKAQ4zSaX4wguxfkP9VsZ1ujMfaknaY52j28H9wdqMjkaSZQf4CqcnYpmGH1VzkgC
	oMnnmpmtj3gNYdF8uYhN0Pu30GiEbvRJ7Q6dUCs7k+87Xhhwjks9TEXmt8EMx7yM/ce1LhfIRaw
	zPXi9udQF9O8wsdXnko0Ec5kFjCDzRef3rRqpaJL8Zcro5papCBUa+jJqo2Fnywy6+vXyEKlTr/
	T/OHXxC9FCMOU3q0tuOLtyKbdibqWiIHSLpLFdtYdC+gzR19Yos2BGKs1NPegGhrFfJ+ptDPM3h
	y0EV8yMty448Kf6EjS4tkuZTlsg+e6WKiKrhDMHrEE2E3nEUBIu7t9Ttt+e/PLjaviZP4ImW9l3
	RzJdwQgEXGX/TZk1aNE4h3v9dzb4XhG1ZEA6TvHE25MGitJGZ/J9HeYdX6vaPRMtWsnE86hFEuD
	xEy6ODrG8MMUc+jasukJO7GoJVyWYtPfruKEBVP9UpfIvNZ6JykaNDEJ0eDVuCHk6ZNMoAdVQOo
	Rx2knU5VdTbqO8Z6h2vkoW0IfXSQA39L5raKd7FlZGmpIErod5BjujhU6yDDuHCUGsFDBVDl2uf
	hlp/g4PEzGoSrSfxkbN14ni2C3X5m711C9acp4l8yceQA8ua63GpO3lMOUcKOSXymXit9iLUwmx
	rZc
X-Received: by 2002:a4a:e914:0:b0:723:7b11:8f87 with SMTP id 006d021491bc7-73ac3e0ed9bmr17857497eaf.19.1798506103445;
        Mon, 28 Dec 2026 17:01:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:14 -0700
Subject: [PATCH v6 07/25] serial: xilinx_uartps: Do not reset FIFOs after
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-7-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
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

