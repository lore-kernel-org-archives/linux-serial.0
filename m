Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237749;
	b=G8MDshasCFNbTM07V7E1OaWdqSkJ7sZs+BApe7z+rWwEFO+et6Br/8yQY7jfFNVHA8uu
	 e36knlMpnKBZUQfSIcl7yZy1cKqoiEnkf/3OsYIHfBi69AQyyeIA7HGTcbuseTyvnyr3w
	 s1qilVqeDlkOGC/yq+1B8SgKwNuBbti7Nt3SLUix4zlq7OVwf8x4lO/8/Bae9NIk5JDAf
	 JSGGG0KfgqFMXEiS3tiWwDyEyLTvSbTELPxg/jfWf3LWg5l5/+RE7FfuzB09+oiVXSa+D
	 dADzOXMKXPejw3Wm+QJ7P3qxFHZYkfuTaqLpXhQ8IDlo6Fum08EoU0gfQ+9O14q//6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
	b=A3VKDhLZWbfA3B4Uuei7P82IRhPBbu0GjlXtgjn5pBZ39CjaufKGQtdaGFLYew4cAMRd
	 Shb0A3BVJtZPH5zeCgwEoTj/Z69gqcqbQMpEds5EINfTNulWlKxoQ673WxwpkPTXJFWz0
	 o7i+hT14PUvQcd0UrgQKI3fYHQ1+L/5uiHVNDgqFWqJ/GiJZ0ouE41HjWU7B5OaNF9vF8
	 MaEh9fGAHipvQvhbNk9HvJ2lT6qtedmVU0rQCtjl49p3Ntxb4JQmonK2ORKeKhm1/xVgV
	 J/KPwlM4Tp343c9PvpTkP8meoha4XWvF3y4T6VbGh4UrEfnwQ1iuIEgeKoUHl+/wmzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633C8606A6A5
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633C8606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2QumhGK
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-702fd86d674so3969286eaf.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237748; x=1797842548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=v2QumhGKTLxqeFWtgqntRX9mvobs0nmG8wfDnjPcre6FM3+Rq8JL328POnOMF7PTJ2
         84tDFduyt+StjILKEGkmkk+4rffjsmJY12Nv9mOXnFLZJ184EpazNy9P8E2bm9Lns23d
         F0+4IKH8y34G7+pE9vuvzb8Jybuysdj7iq4KyjZGhqZwdX8uqtcDQ8iqdfpkPOisw1J3
         MYF2teaZI5AZce0IoqHKbP7vqVPj3OIxWTFR18P1MFTFkW0wMMUkU76IZBbj+xZyTHJT
         Gm7rzoJNz/gVBKGJLyUF0mGJJ7j2P+kiAniblZaVhdb7SEbfnO1pC0FQPA3CJfju0sOo
         3a9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237748; x=1797842548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imDDNXzHm9hAOAdAbxL55w8qwssCeb4aXQz3Mds8Ieg=;
        b=B9u4UHRkfh9IqJpbWRYY/TMhMPo556O5qP3O5lqxfS01+ceaxL8Jq48OonkaLyVHSb
         wrR/wvD4JqSgzSAaAql1uDEIjhgrZf/4JsAupuogC7TTw5fe1X/UzJBKyyVxC/gCu8CM
         cIt5COvTEx7D0G26/eeW68PovqRHyNaW+0G9NdjmwTKa3pRSPCwWpbpUnIj5SgHzuMxV
         4XUbQNJQThBjVt6Rt5iUiSlFwZTjX8jGUUGgxEb3VP36mzRFhdL5ZebC3aJiUcbsu8nP
         XsgiYeTPEnMF8WzaGeNPHG9v1h25CnFfPTMUpaeSvdh4FJF2eyx6XWhhZFxh5ce9rrdk
         1Mew==
X-Forwarded-Encrypted: i=1; AL+hErEz70CNMfkCsNXktEZMVv1PCliRpF/pzg6V/YTuF1KY2XWIWate87TCq/3DcYIUPQuX1nYtw3PkZn8hBp8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iLFHsw1zw2y+JUanw6Gs1eV54SLvRYrjiyLikpBP7vSw/+UUE
	opf7ROFOyb9mE40pi9anL14md9sU5unLE5Ttgdn1J9IRvuL+KLsL7zLR
X-Gm-Gg: AZFdTZcIIM3cKyQCDidxpM1Ll7JWWGjLQRPkL1XLC51XxlHe2kESm76nY75O33c/Ynk
	NRSZu4PGhp7FVCsa6RZGVOlhni1RrMlVpIM1AhyEUo3TB/fm2PT+1kN3+TbJM6zFd5YJX/8UTpx
	ULSoKXtLGFuv0bopr8NNsbSDT3QEdTmCgO0PsNWILb1HnNcT8c2MxmwkT/JfDcGYoD6XVxAz6el
	E1s24A8cgHmFOYSxqsexDCbxMOFXs1aP7PZ7i5f1PpSXNL6dap/ioZogvlA3jA25zL0eTL1edP1
	DeL4Lu8dnicqL9eRr0r/GKW/UYdTNJu6NTJxf+NHs7X8TSWdgw/gDblKon9pwol3y/0l0Qx4PkV
	2aYK2+rBdvTpEVVsG3EV/WS4sSoL4da+0ELJvtBYq1dcUL3H37lfUMwSul5KKUJLr7ZA+elD9XN
	vl2VC6/lSE6j5cyaUKz3iRyHb/jcglJmJ7SGvhqPxxZjaNU7Dyfv6H/WxrgIDWNMm1d4Ga9DmSy
	A/6HwoqqT0COt1ZBj0+cz55/6YJKA/NOUCLWmGig9NN2/dVYZ5KmTokZ3K18cgRS2L1g/I3lU5+
	O6zvzUi1ibmLrLa8Ei8g3ycjLdAEgamDNjiv+B4CbicaCVNeP1Z20gaf12aZWLFoJXRfT14GFn/
	ZdxoKBAO3bm82IHJ1F0Wxf8un2xIWCSN6fmXKc8eplAzIJNMlVS6fRQf8e4bNtr+/2P4dAByhSe
	oHHgQpp1Am0icLs2fCDfvRnXYgnOHs2+VTLsSg4SA9fkOlAfju1/wgFWgEmnHZZUk0wWu4C0Gs7
	j9u0w==
X-Received: by 2002:a05:6820:820:b0:71b:d053:164f with SMTP id 006d021491bc7-71c624fd714mr6155360eaf.64.1797237748405;
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:19 -0700
Subject: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
index 0d7ffdedf339..39e86b3d6eb2 100644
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
@@ -3043,7 +3043,7 @@ static ssize_t rx_trig_bytes_show(struct device *dev,
 	return sysfs_emit(buf, "%d\n", rxtrig_bytes);
 }
 
-static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);
 	struct uart_port *uport = state->uart_port;
@@ -3064,7 +3064,7 @@ static int do_set_rxtrig(struct tty_port *port, unsigned char bytes)
 	return 0;
 }
 
-static int do_serial8250_set_rxtrig(struct tty_port *port, unsigned char bytes)
+static int do_serial8250_set_rxtrig(struct tty_port *port, u16 bytes)
 {
 	int ret;
 
@@ -3081,13 +3081,13 @@ static ssize_t rx_trig_bytes_store(struct device *dev,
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

