Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533924;
	b=Pacf6r9E0b8zDmo6hRnR2FOO9KsjGUqPw3Wx6si4gBcwJhF9tKwDVwVmTA5uKJkeNv3k
	 kRJfyE8xQMrhxn3fprCtUw6EgNB8RDfAggFN0iVu83PKcvsnY0BHLGgUqRIi+2kG0nerK
	 TqxbXw3DWr5yFRKRMQauZOTWI8QPeVkCv135biXkzBg5j3JLbfektzzUvZ6ka7/6v6sO/
	 GezvcIKmmKspoKiQIodvvR0yTvJfngCHk0MvcdW7R/owdDFL35VZc0rEA2HLM8+XWkdue
	 FpyWTJ1aiUT1S5ZuUHUQ41KfEOC5wnTUEbptPX8r7Ur5dhWfI/Z/a10Vyp+7zRt6jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
	b=CGoQyAoIh+1Kdxkk956P7nEWsi14Hu51ewhUZjfR+VlGKY8mncsLPBHufZSqGN651MgF
	 ijf+H20C1UDdr5oBkpXlq2gYfHgno2hIg+CU6zRdwYgMdsmRC1MXTHTgA+UcOLFDfAlHZ
	 cirgwMOEPEFL3620ZIxLRAN2y9gosg2yvHxvqeTQ8jWVI3+GViARJ2y/I9Fia/ZERucHC
	 xNmW/9bF9NWmW8YPCkv2VGQ+RP8m8j1c63CrJrQtk63aJdVr+uFIsPxQ9xmPn80Rx584b
	 n7Mx2+Y6osDIsdee0k4hPVz7+51Azd1XMGva8nfUJH7ec+cpzUcieOa3IP6EMb2O0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGDZRH99;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D558606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D558606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGDZRH99
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86473d9d91eso510219a34.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533922; x=1798138722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=TGDZRH99UvPz72cN683OcbsGBDrVRws+wAp79MwAsSrvALJ6Z9WfxJCXvrDOf0CD+U
         /BBx5BasAz8Y1OUxRhczVDrKpJs/xAgchkD80aPz36ebyJASEqpOznWGrwk7LZnr4dWS
         KCxUWZUglpbvBjW9WcVg00AY3srjYWPka+lHjhcaeuYDwMPKfRyXuQRe0RhkdIlbkkf+
         5425fhv8ntjQvtvJAMPNdUUnKkcEC/dy4SEF026e+0DJtsrdPRv3KuSKEV3dDFUC9qWr
         y339Y4xzpzCGK8WrXigheS+VPtQjJoEcgCV323aUg1CVE6QbBPWcAIb8K0v2YzakalKS
         7aHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533922; x=1798138722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oyXcbCkzNXY05IVOfvsHhF9kXKDc2Hx3JTUGS+NTNc=;
        b=z3Hh0Rx12ahDpcx9FhxE9tbO3R1A2ONK8uRDKHwRGCUXqNEBozM3S7mcAnP926dVUl
         m9ZDDXwNZmSOyDw7VN8em2DLbkFDjsOipJNg8gVPZbZyMEZUCJ3DGsNrxRtrji5birm9
         JYw4TDHdUlJHASdKepp6WyL/CmqA4sE+/U+hX2AVrSQftC/SODiUMzzBSiVhJHyBBWdD
         86DMbCarP21fgKuSjoRDeMi8wUHBzpViDm/FKZbJ/hkOjX5E/pwmyB1z7N2W01uflME8
         s0spdmRE8y6T32WtiPhEBy7ro6slUWi7OigxZgBKaanyBI57dA1B+43sv7c6uGqmwNV+
         TU7g==
X-Forwarded-Encrypted: i=1; AL+hErGdNiUqfOKxHEiJKCbjqVZvyGYgoJpR1Is0b4nyTAjf1IHh6ozQEroj2pauxnypJQSQfWEcPQ+/g3Pmclk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBzJvGn657OY2pnSwYZCT9Q2ve+kvIHZa4NcJ/V70qOu4bD21L
	45zbPukXR5RxYDiFT6wxfoGJ1sBSd0AfxQ12PKuQtweNdPciqIqEQSd8
X-Gm-Gg: AZFdTZfjmXwNsPRfPmz2mnkhGd11NK8nMS+5UmY1vAdqlTBXgv8MRK7ADit7tXJlv9b
	6q0949/103vwgYqzbp95M6uGYIkYfjqiPrSZAHxTDQmIOSnOytXYOW0ldXnfPJIeKdp8gYqsESs
	K3v2cHwLfLh9ucG+53z9xYj/ajzxyvT5o16milrIPO9cz5CASkE6cHQuD5QgMK8pKtmE5CmHLhR
	YeVwFt3calQmFD4cmp7tVsHahWSfPz9rfgXhSdOMv2MeutOA3lz5CQ5xlx0OsBRr1x4SJbwR33S
	Er5u0azj+Jw6QInCOKFd0YUUK/FC8M+6gNavz8k4CVPRpn00cN91WHOoGC7dSNs4AxhL97rG1GK
	t0oQnXF9PYwo+kcrxzsn7LDZtqNvddmydQDsF8GProXMVap1opZYSui46PLKVzB4iWyciQWUigr
	khZTBt4DCxG0bwebGlsuEzyuRfepvtcS3bwESnjNjwdXUVi1CdRLwOF9eCIY2liptatseltUOW8
	Pla9U6+GaMyq+WvYhAM9ffnrN9QR4fZhizuPZhOLhzs039swVcGur2wAMlf7geLX7ohSnZfzgJE
	M4QbiGA6KJYtNoiH/Wul3+6+QkzgZShgIAi9iJT6a/s6CYhUzKtzvdtRhRVM43cia1gAIASOUd5
	/XAMSp5UJSRVRUZHBmCS/b46wcnEEvfptfaJqNuoOLQC6CVdrJpX+s4GyOVqSQi4HJJD5d2asZy
	uF0EVI+IzPTmBI/WS/e1AU26HawZ6kEPDoSvhqArJDR/tZpO+AeXL1/F5CTQZ6UENBs2g+1gSDQ
	Tw=
X-Received: by 2002:a05:6830:681c:b0:861:5b84:4fab with SMTP id 46e09a7af769-866304ac26fmr2046813a34.27.1797533922521;
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:33 -0700
Subject: [PATCH v15 02/12] serial: 8250: widen RX trigger byte counts to 16
 bits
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-2-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  2 +-
 drivers/tty/serial/8250/8250_port.c   | 10 +++++-----
 include/linux/serial_core.h           |  2 +-
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 6225027ed7b4..1f4f66321d41 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -69,7 +69,7 @@ struct serial8250_config {
 	unsigned short	fifo_size;
 	unsigned short	tx_loadsz;
 	unsigned char	fcr;
-	unsigned char	rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
+	u16		rxtrig_bytes[UART_FCR_R_TRIG_MAX_STATE];
 	unsigned int	flags;
 };
 
diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 3be75d2da1e0..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -258,7 +258,7 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 3bb4cbfef3f9..92710e1ae7b2 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,14 +2993,14 @@ static int serial8250_request_port(struct uart_port *port)
 static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
-	unsigned char bytes;
+	u16 bytes;
 
 	bytes = conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(up->fcr)];
 
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
@@ -3050,7 +3050,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3080,13 +3080,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
 	struct tty_port *port = dev_get_drvdata(dev);
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
-	unsigned char bytes;
+	u16 bytes;
 	int ret;
 
 	if (!count)
 		return -EINVAL;
 
-	ret = kstrtou8(buf, 10, &bytes);
+	ret = kstrtou16(buf, 10, &bytes);
 	if (ret < 0)
 		return ret;
 
diff --git a/include/linux/serial_core.h b/include/linux/serial_core.h
index 59e008a4406b..f2bce9591125 100644
--- a/include/linux/serial_core.h
+++ b/include/linux/serial_core.h
@@ -460,7 +460,7 @@ struct uart_port {
 					       unsigned int quot,
 					       unsigned int quot_frac);
 	int			(*get_rxtrig)(struct uart_port *port);
-	int			(*set_rxtrig)(struct uart_port *port, unsigned char bytes);
+	int			(*set_rxtrig)(struct uart_port *port, u16 bytes);
 	int			(*startup)(struct uart_port *port);
 	void			(*shutdown)(struct uart_port *port);
 	void			(*throttle)(struct uart_port *port);

-- 
2.53.0

