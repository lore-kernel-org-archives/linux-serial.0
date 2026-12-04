Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380152;
	b=KLgXE802LWTUwj35VsomNMJOJfEgxrF/AsQgaRvi1b3K4x6D7lWYRrFp2U++DqsMeLiC
	 hyzzUQk1NAf36s+kvPhuybREILvnosrgS7Kz+Na/m/hQwLwnN2VaDWSKuAIxjiDGh7PTf
	 MbFQDMnEN/NZBmrhBFUJeK+ga8sdJmkNAqyljmMBAGUyRAFYZISaTMH+nHCVB94wguAui
	 Eu+THBpM9dohBXinuIKl/tk+MuuP52Si27XKIO7zuA7xNCYVXI/Rxk9oIixIw72aVIH4C
	 G5mjJl2IjuVQ/g7Y648C7VS23OP6OJL58ZpW19dNEKlYuIw4XP/uxqS+HA/oBRwW6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
	b=T+qMQjzIsSR0VqPQei1uFh7pMRl2e6j7EboPVcXtgjGgUOjIK6/K9fLBntsl8xkTlYQy
	 wWuRkgCSi0tToTRhzawpLYtVZQvXSPj+FInYVYJRpo/LhgYsj5B97kim5o/Ykeoe1IjGv
	 ZeWp5pIj9iA8KzaeXVHy4E6mrvpgYqeIQF1Y/7j7PInB9/YXBoDKdm+RnzSNwLoD1YjTp
	 +5YG9J1iNLGCPc3LOFnNOCptIqQb4Fo+CUiPnsJ17ejhLBOOf0fULmL0AuzM51HiN+DUP
	 W0Eg9Fsl9M/ARehnR/CZXcpPES5Mvm2K3wZrKoIW6CYBlaOWEBEfV3CIYrN2go5lUMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cITw8sRS;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7F5606A332
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7F5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cITw8sRS
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8479f46ecd8so378936a34.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380151; x=1796984951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=cITw8sRSJVcWF/Qf4o3qXX+M5pg7N8aaoVLhwVo7BvAt1nn8ds9xkDVcMFL/FQkrtO
         i9y/gRLLyIohMMUmiCDDjoPun5LeCzyplOfu/O9H22NBIFxOAbkgboqrZqTDHyQ+XpJg
         bz6mVI7ws654aggyUdgTYY/9nvb/7tnAWiyGcvqBTOH0ajaSit0rCN9UeJd2xeGOVCK2
         7T1LPDBPmnUSd6o67RVIPheq1bw64HGVFyQ2YhDs7kekEa+ZaKI0xxY6gwXt2lezu314
         RUgvbSNBnb6Mu/UW8TWDh11fV5X2KNaYBG6tTAZdNPYh4a0srfe54tYddvs0hW4equY1
         MV3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380151; x=1796984951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=vKdsT57/Ps+XESnyziqD9IP+WhPSdni6NuG4NCKOvtmXMHr7zN4D1+c4UvWxmn93ya
         M+VUBFEgdoWuFhbroUBFv1Ku/U+jq0qZRB03Bs5HikXWNG7EIedIxEbnHcd2xPqWWLZH
         UKv08bEZVl0FRfiH7hnfd97/Ey/wQqNoVzOQkWWVF2gdy1g1ahieIeB14H+2j+tDHFwD
         GH/7v1ZfGtw8oxTAaocb+E7aaT66WHEnGcNc/5tdOGNPrxOKMMPxzhXJkDEiFCe8uWlJ
         hBORSnATucCm3nlRzx5o1jcRJAsu++6JR1kDO19DgSmmlATjY7quTBA/wGeUgbRWWD2b
         8JRQ==
X-Forwarded-Encrypted: i=1; AL+hErGpPrSPLgtxpEOiLUz2pYgVTHF5ez1gczrMvvqFoa+ZUQDANWzeFCJ4st9CJqNbZx0iT3fy+dluZw9HF9Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z98gvEcFPvbgIvS47zIa/6JWMFM1vtmu7KkqpDI8iyq8T3HocRn
	6QUcMz1uLjL13phfrqEZq3rTzeDNDN2LYJPjioDmiATSqJc/Cow97DfM
X-Gm-Gg: AZFdTZdHGRlTdN5T4xVMT2YBuFdboliOVbOFFDcLorKOJeB2ge2H0U8IATMlP+sxZit
	ZxaSq6nyWOltDpeqtc/xQrXFH7IiWNOyBnBB/kTa2N1dW7GICvzfBUNsRZS5R1UiV+zxCa8DgJl
	fWN6LE3AxGbt2Fri/2399q+Ip/brhj9bdvL8s1prlJf54RtMvHhM6Cdj5uW/wF0EFu+2IoTOulI
	hS/XcHvFoTdPmZ6zUS7gYLB1FjCsky2gIjLI7mm9iNKw96/M9KAeUeutYBFZehA0JdvtTAyF1zl
	p3odVSyh8DtNJVN3bHepuz/iCYiXHNuqT8RG7qUcs3vxrWbdqxFPhmtCiLHhTYnB5ieGcyP+Mjl
	rhya0p00PGcjiCzO2ezuAdnp/oh3yJ+nFtLrCyyCwRyub51sDD6lb4EF6I3FV/rfP4e0CbzkhX+
	W6O1uwEQk3l7+xifvFSr+PmGo1Mrs586q8DKpAURlUt8RWF0BqW1psbkoNmu9FtxAzCEqTN1itA
	riatdlgvVKQEXdOp8MEAj6xlGLR0gyoIFIbI7VTEF6cPy80uysjCQ5vOkcVmthG6bJooMuaxahY
	Vr1gaaDRNrD/8QAKsleK0kO0s3XVXNAw1SS6IWk8F7X+vHeyUqkIERkOCwOx7BSRqUDKNtzYA7m
	TPUcy0B1vz/qLfaXRG++0S2H++q/o7MNw/uj+TwBGbkY+x0JSgBgAAc+F+hujw4LoJ4BPM6euy+
	NwYwXxcwLz6aHw7dejZPcCO3UX53m5G4vY6YhudMhq1y31Sbkk66nDaw==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr1858017a34.4.1796380151213;
        Fri, 04 Dec 2026 02:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:49 -0700
Subject: [PATCH v10 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-4-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 939b7d4209f1..8729619160ea 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 452851815ffc..73bc9e7ab703 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3015,16 +3015,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3032,6 +3031,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

