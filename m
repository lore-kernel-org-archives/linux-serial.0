Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391754;
	b=v581tzjTEliwD552xp6qz0FYJZucstFQXEalgZoV/FgK0fIVS4mXqXNMajAKgHMpNuKm
	 dD82p1qaB9KSlU9h/fZLQuL0AeFERrxFbp41WqaXScZj/09ED3QSbglVo9rjoIEZnP4to
	 JEkNUnuVWXaUEUvHxQFf++sb/K3BCn5hsALXWr7BullCL24ierDX5mrBPJWLfAzDm5Dzp
	 Gr+JZ658d8L8j8dQx5krNE88em5j9G8C/Y/HCo7gYMgaCtOZ/Qj8EIuq9c4JUE8i/k/Z/
	 /XIpaHe2c0qZ+1gmFtrLXD/sJUJegspBikQqy13o/PuCsOcH98CGHwp1+OP+3s1Wz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
	b=t4Iohk3BIL1CIO9q0yO4QHU5ThNEmixsQXrFtUvwf7F0BtQdGc519up0rJl2UKerQRn+
	 Y068OlYEw7ewNhKxpe3dkEyHPPluWV/hVOpnq/8rCub0IhJFfVm94KA1w2zGJMMZdKiAo
	 F6wpEir0AuGzg1MJcs5frXzHcYSlUAarKgZVLcqRQJ5slQ3aDtWgjXEeOB0oXY600W2hP
	 OjoYxh/+cDUriwFUPCm4Px8Mv50dTJuEK9I3G5CjqC9EtSmaLUjITrhVYYsLj9cHbExnM
	 0GtcaSeCaf9rg3WnLuWtmE98oe3Zj8fS6mwMOazjrq4vJlNsNyktCZAPq8FrpKpBcWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TW1F5kE3;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED99C606A69E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED99C606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TW1F5kE3
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8651abf0325so886899a34.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391753; x=1797996553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=TW1F5kE37/QnMcAzYNT4AlC8ZoJIH6djJw4eGy31W8uvcCZuMQL4ojPVqI/froLdwF
         1Bdjh42QsSNnbaivC2809HYfIHzp+MPm0+zyd/uXQmbtNgqi5fOjiX6WnVbBib0htLtB
         /8QsqVvVkVgICkKbnBh+7OfNUOEmGJmp1RsgZ4BxR7QcLuRhBPjvLdpPcJYOet4Pl6cq
         jACj6Dv9k8cWKWBYQlqAHFO04IBWrKOxKtLnfpa3xWkPwoj3erqWsV/pibnUVpv/iJ/s
         ga3Q0yiMUiS7JEztX3AbhkkjhvLHCXhbYUivGJ9BlDWv/DJ2nQv2lEo0koGIwkDtrIw9
         WzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391753; x=1797996553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+kL1vWd/p86Ad5UbTl6R2Bd8s574ydwH5vNPNkTPIA=;
        b=BHbq301YAOoUcqBFK2euYRCoA8UDj0aq2SnGYJu4+214C9Vcx+K9Gm3xhLONlJRrkF
         qgxgUJjCEVi9K/iVFgBSn9ppJPvXixzJ30M0FOgBfB5GxiCAsDu/GS80V5upNSuLN8lT
         SGiU+4GSnQBqztYUwt7cVE9XqJEdDMcYtPvHY9KZz5wdf/i/miCqkWC1UImSQMgHORx2
         dzQ9EEcrPnpaikEiFkjQRfVJ3+AWE+25Z4fudl0VPyAoK3mNsWJs/y7BCICNmAiCbJ48
         dmUgBy8o3bdBrq+SYYp0zhehXwauJ/WxXxYCOMECAA502vC7pozwS8dOQVBLzhDhCOEF
         wfNA==
X-Forwarded-Encrypted: i=1; AL+hErEUFdb+krCJSHkjPIx1HAVI2mPLVX4Ra3Ebfph+vMcxMtZRl8ajyC3GQcDIO4dtHl9OefPaUs+j0/7rWPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7h2z6P0Ms8QaLhvqlIlatXW3bjd04yvXCboXNh22j7gkol6UG
	LkUTZ19H7kILJbuhL9eLMgGqH6bIr6rEpIk87Fje6z+il4Uk00AX19a2
X-Gm-Gg: AZFdTZeo3K7TvC3/cZ7mBfuaIccK/hRYU2o9ypoED+sHLTyBLpCGW6rcEmnDNX0rUDD
	SwmLK7zwE5oYWqAdJbnrwPCTMm8Xh65tqK3tSPPQBMBLs0UXeBI0An9hqt7VKHNLTH0NC6IVY36
	ci9QnceCUG0vApzz7qRmOoUh6LCmghfKF2Nvy4nK/W0wZPU4IhbZZI5kEnfNv/1124/a+/nnW2J
	vbPMxSbtx5t2BifUYUSYCCxNL7+q4y1Sa91D1Jlu2jfbqW+raDKI5dUztYsPbG3nXujEWxWbFYs
	oOCOw1yRO+uYBNW9AyXvV8w1a/QXW2gPSJa4vWeJWwtBrm7Bd6UFfGDQ9nTJOJ8VUyhqP8YW9FQ
	w6Gh7B1wibFbUqdkXdMpEflyJBErOilhJLvR1wcl3/Pp1I5z3ScpPoGEUlH3/97JtYTbEtjclD7
	e9o2VUsa9iXaHoT5gyZ9Oya6ZbXzRTMD0mlMMbxSdM+gQzLWOgNTd1AO2vGG6gWCWafNFrP8hbx
	T+DX2qu4RwKIajNKH+W765frbP6r9j+PSGmVKQ1iC6Jfw0kxSES1mNQ6JehtFgRBAcGkDZHvBGG
	bxMnwBBYoHC+jSN6fYmWEU2FRnkbgf0locYFMoHg3v62fcx2ZnhTOJ2gxMGCCivQtV6Mfd0EaRq
	Xog03MOgj4/gp2HQa+li5krW9Xt0fWP/iGQvjLwwwqFvGIGaEVQnozda50EGTVPqNf6CV7d5UdP
	eg3JtKCXJihRpsF9872A9DKQ37xXYGxsOf2b6Wm/lL6DclVbYfIuyRbpowFNfxAoQKURvHWlMmq
	3Q=
X-Received: by 2002:a05:6830:438c:b0:862:c6cb:2e1d with SMTP id 46e09a7af769-8661cf25445mr701455a34.18.1797391752921;
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:02 -0700
Subject: [PATCH v14 05/13] serial: 8250: widen RX trigger byte counts to 16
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-5-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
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
 drivers/tty/serial/8250/8250_port.c   | 12 ++++++------
 include/linux/serial_core.h           |  2 +-
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 7c337a03ef4b..1da89dece800 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -70,7 +70,7 @@ struct serial8250_config {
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

