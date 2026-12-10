Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894634;
	b=3abxsjyNcI/eCehZYgZXl+KU4E46AZtFGwqQ6QNQvy53pv7Uo+9Vaiem8Pnm0F75zpAu
	 XiLwYUZzGwKzwnLv/CLJIzhsS0COriDNGn1nd6b6tgWCK1efjkQFUSp4G62etLXkQB7qX
	 A5j1yhbehstyzOexgFJuO6eLpQ5nq+uj1PK9JohTqtGbawOksH/CdfuTipFuTVwrMTpxq
	 ES7oezdI4dI0fNo7jAzAO35FxhweVx77LAHSHB5jpnUx6ZmgXuB35JBjArdeS7HHzqVHZ
	 SEYl9ZADdn3Ub+KlipqQFwLs2mBI50v7u90MEfN6mXDSQrC7QLG1KVdnI0VVatt6hfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
	b=l+HxIxM2SBfVahwCnju9kdi6GbAYfD8BP2kK/P4lIGRZPxm7UaHxIAIv1wpuSGOcrRlG
	 vwBD8OTJKsqimJy4UoiO0Ec/wDrWanhxyw6hOmdmVkeuy+Olmt3mSKOqNVWlSTLYggyXo
	 Z8/fGNYsKH3700+RxHIKNjrwP3z6YUukl1krafZZhb4ZMJfs+isWyMVJ8RxqRx1WLZp5T
	 IkrBwsw2JS7I+JBQShbUzG/PJaaoxYdWCQ0NyOSp1FDegK+Ylw/xt1X/0vLzG1n2J0rai
	 bt+uGCU3G+jKxx7kiyqUsBNGqnbQB0bVrBCPYXBzjvqgfzS+jepPypmTc5QDfC6ZXiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpHwZQVd;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01533606A33E
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01533606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GpHwZQVd
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8633b750a19so885488a34.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894633; x=1797499433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=GpHwZQVdveUyD+86TcRA66+BMKvF9M4Kd5HnS8/GAcDZr4/v/VtIWtY7EjJ4EKM6Vd
         YQxRhWBqRPorEQbvnNrofJcJhgnz/j2bG+mRVu3U3qjxFV7PKmxiIaKWVUfPVPBaya/5
         bq6fjx3xYjNNkv1iFHKBtasvgaLMG2KlV0K+Je62411b/nC+3ukbTYhAM/TuG83MxK+o
         5r6EDH6TuIkqtQw3vNlCU691Qkye4c/0vQCWOf/Brqp8xYPr8ls19ht0xZfJDueisVt3
         vZdy5o+YLO6+PtksGHhJnhOjPsY6sLlCEEtv1iHrTjj2wQIEJQKwmji82u60IZQoYalz
         K1mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894633; x=1797499433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yt8Na9+z8jwKaa+A7aNyuD0z/GBSvjQyIs4pNMs8Ug0=;
        b=qHozamobljl2AAnZaR0ofLhfPRE5UydFUnI28Fk96SoQ111Ah0m2wSOH5Ce8FGCMmu
         JQpOrpUQMkv+1pXIg1Vyuikw/tBLTivPwQBUHt6dqK+Kdt1XtniLY3DgAA8dlqJ0n+rL
         BSMG7Hp5NsBXcCGv6+GU+ixC1UKWnVh5XQSwU65fh7aR7XJRmgbuDyw5G9njgRPS/cOJ
         mY/Lmyqdl2th7O70Dzgp7tKvmyWPv7FeG8Gnt3QKVjj20gh5LW5vDo3zYacCqepPRVF6
         k+fn/LyOZCLu0l/+p1PzJ2ySj+dBzajy5E8gzXn29T1IiBDZNEQsNzJDXUMcQIclBJNq
         BhBA==
X-Forwarded-Encrypted: i=1; AL+hErFUSI57l6jfqUejtYgb0ZYI8vSZGo48jDVAUZH4h5My/fk9a9DZv3Kix5lETs+KBV5qBIPYu+awdsStlS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jmdGaUQrYZ0o4cMYgctvKE3XsVd61vQuQ2I7+MQayYlwmidLU
	vIDlym6Q59rsng3UmRijyFi6dfEHg0nl9fuI8tgqGWHE+QUo5mXDzdak
X-Gm-Gg: AZFdTZcRMxcXMCR838FNNVGfFVeS3V7+Uy48NfYdAzFvPzsmv0/yIa7CsUCG/n5wgyk
	NcRCO5BlpSrExQM49TmsQZu3M4OVcShwbD/cfBY8EF9V2D88fW/pmPbpcb40HMWTAA+iO+UvzoD
	NsstmKBmYqw3FFKJurXconlriApWTnbj483+yOQ2hPKKs+W+2anpGtQ4p5og8okvMWWn6oXEPy1
	6IcPxflajVGU0hGn6jeb/4H9ef8L86iZAbCgYwRPru1Hm1nKDMsx9Llw0xtcdhF/uOEnzOmZ0PK
	rJzJFb8h2fRj6Xn2N0qPh4T7hjE6z46OYewfzT5QGio4vemcOrpp/RnmJ0k8GAfINWmHfarHDMk
	RdvRsal3ehOQACKgonC854NPzNNhsre7Ke6Pyn6Ewyu9Ny0b+yjUrQN6gSIx4W6nGxzXgSjUpib
	ZhmqoJat9y24FgQfLcplcxtMO8PccOmz+r5j89q33fZLMKqkdFH9bzJ50SexTewmm3Yq2T3yk85
	0y2aubTSdgsgP1TDO3HMpfXgXwiyiztWdf7g3sqrxkCJHgJ4VlfxtOlt9ZFQ5kSzWW2qWhSR6Hd
	4qXT8exTh0UuF1b5Y9wyaSdGoIleW1jThMfYZXh08hi1wvDZdiEncylJaT/GeLuiF7LK2YtRiK2
	2PtjwVKBvKu7JDi3Cp0uC5zIgUjH9uP2VWyM7nb4NdaKiC757eu4d5Cx2OdGDHmI0fgm8xiZVip
	hI0QquPSVZKal1hnYlYgHtBO2aWzZnacE4qayKcaSN6sRNqF+CbcaU071FpjDm480GisBz12okh
	tc=
X-Received: by 2002:a05:6830:34a9:b0:862:cae6:db3d with SMTP id 46e09a7af769-8643c3f137bmr4930431a34.11.1796894633055;
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:02 -0700
Subject: [PATCH v11 03/11] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-3-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

DesignWare UARTs can have 2048-byte FIFOs, with receive thresholds as
large as 2046 bytes. The byte-sized threshold tables, setter argument and
sysfs parser cannot represent these values.

Use u16 for the threshold tables and byte counts throughout the 8250
conversion and sysfs paths, including the uart_port callback interface.
Keep the FCR encoding byte-sized and preserve the existing threshold
selection. TIOCSSERIAL can change the configured FIFO size, so check
the Moxa trigger against both that size and its physical 128-byte FIFO
before writing the byte-wide register or updating its cached value.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h        |  2 +-
 drivers/tty/serial/8250/8250_mxpcie.c |  5 +++--
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 11 insertions(+), 10 deletions(-)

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
index 0a3fb63991c1..3b2c3e7b034e 100644
--- a/drivers/tty/serial/8250/8250_mxpcie.c
+++ b/drivers/tty/serial/8250/8250_mxpcie.c
@@ -48,6 +48,7 @@
 /* UART */
 #define MOXA_PUART_BASE_BAUD		921600
 #define MOXA_PUART_OFFSET		0x200
+#define MOXA_PUART_FIFO_SIZE		128
 #define MOXA_PUART_TX_TRIG_DEFAULT	0
 #define MOXA_PUART_RX_TRIG_DEFAULT	96
 #define MOXA_PUART_RX_FLOW_LOW_DEFAULT	16
@@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
 	return serial_port_in(port, MOXA_PUART_RTL);
 }
 
-static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
+static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..31d15e52a7a6 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2977,14 +2977,14 @@ static int serial8250_request_port(struct uart_port *port)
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
@@ -3042,7 +3042,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3063,7 +3063,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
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
index ca8d009e5c36..e2cebb9e9bfa 100644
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

