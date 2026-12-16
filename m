Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391751;
	b=ezSu9H+JZXjMF/FE7xTZ4v2BGgS6W3Ho2saM/yHJDCMCm0MCO0URw8mOyE+vZx9nHqe7
	 4zl5YiN+SVbR7T/TKW71o3yijG93y1vh9eMKGuPHCh3CIWNheGbMIggQwfyq9gJ+9xS5n
	 CfP4YowLmLNPcbK2Lkok2vWCbNjSgylls11dA9a5orS4A680DeWUlaiGmbO2KswdMzMRe
	 tCBtc2MCmfb8f58DsCHt8eED6cD60PPBXhGn24TJ+CaC711Js+L1M8TLpUD4LgMjD/6/4
	 XwQ2suQ7tIgTSZsPXhyBR16ws5ixvmd4qiSgZ5SNskRQrOnEdYRPzR36blL2zQ9aKGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
	b=yBZLdvOCZjCv3cwa6VYD6iLCd9qTW+WmuMCEzQH1+zRRkxea92hhPam5Wrd5dvS5LW+g
	 WwKt8vK0EZT+kSDYI+huFkfaz1jaFTBb85C5XBpeP7QYhchUGV9LX3/1RzN8+VT8L2PzW
	 3BZtqfyaldOD5asbVwTb2RLQZaW0r4+MO/x4ezlxdO1NSRpSV9s+hv7bH75skWlMsZyV1
	 IrzAohCVPz8KqBdoITf1FLtacZ5/IO6HDT9LaACMkCffeiqV+x7PeXMwnObylfho/h1v7
	 UjUjFYeMwfI5zjekcuGnYV9YfbvoxhsnUqfl/mqOinVHKd7KhemeTcdgpFUSXflXufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CB2606A683
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CB2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rrvn32EH
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8451a619da7so833518a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391749; x=1797996549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=Rrvn32EHYDzxTTY6GfZcGy4HHoEERAd0EN0Yu4qTlRpQEvgX6zoKdtCBPOiaXMa3uR
         m6YnmMPEOLpZeFx7Y2R8A4U+je8UxMBgafEYyqIW1InLBFu5ZVdr3Tv+wt2xbH9ETeNI
         bt5YSbC5w8YJcUszaC1/panZWIDSFuwUzrJHbbPlPE9z+VDDbBEPQ9HzkHgQ9W/gX7zF
         ku5qV16Yq5M+bxuPLpuUPXYobT+oqBUIWWxIKwCxNnmZ5CoAw8sOHwHS3PehQRYD7xid
         YMI8We9rXS1ovib45pUhAx2fGPmIWtGJfO5aRjNkCtJtZlZ7ADIFg1N7Hgzb+hmjgkR7
         yrMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391749; x=1797996549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YDpc5ddaZBq7hvUSPQynKoWN7xvPaM4UqFEnOjGoyXs=;
        b=yyU4IuN0vCmNLHe4iQYoVQFSLzYfdNg3Gv2lwayDbDzjTGOt3LRuiw7LXs/dB4k+vR
         oY0AmP2uCZm6DRFOR9NMnmjAQMOEIFwEMtC14PC0LFSC0JI+nhA5lruNucrpCBAPpu1U
         ZSd1/remGihQToMXKzmxKc7KRRz0Inkt5SA9PZsvkBhZIE/gwngqgJBz7birGEgLQ8KI
         jYtHTSn5SHcxObmHrpg/ZJuJXsq4R9qmscHdUt2kzgzuavjGO63T4dIN8xiXnzhkVKsB
         HrI4sBm3/tI+4UsAdxJzWt4uPUG6ZLL9+w0VRwKkjJHM/S6kjqQnxkMQnQLCdME2uwt7
         jSYA==
X-Forwarded-Encrypted: i=1; AL+hErFx/N+IlV7ztywfeo55gFiqYKlw1bu9bBmuMxNhJNFQcznOE9EKPgJdc9gJrD28kKB/sqmXbTo9TPJZFWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXN6Kv65lqabavBWLn6se+ABlX7r1rNVH8jwVR+F5wszw3snV4
	n7B+ll6wDv2FksG+Mxt4NDyGmbzgUR65/093w4pRkB/fPiEptcTyvDaI
X-Gm-Gg: AZFdTZeFFVil/GZEeEn1Jtu3E5D6xEh0adkQlJpaFRjaSW8TwObrIUwRszr5fKbdrx1
	lvtlppAQpOLc6qN0yAzHzb16l8GKCHgGy1s7CbT5u2aUsBWYXBkccEAOqv2ztJA088S0RFBrqw4
	Ul7PSRTR036otyxjZcPsXGkEhlGNKrFmEXfxZAxTENkwxahoRDF0h9IgxYoMLWz8FiDs0gKuADv
	VDQe75/hpKBYv7Nxr6dBmfVVFKAlBJN44siYYEALMUYvSgZMjx/XBUCU93OKEcQYX3vYj982mY5
	nhUmFF9Z/ea430ELpryE6hMopZXBKnYpMd6svguKa0n+UsxszvQhPo3RII8jygTm962IU7wMO07
	zc+F4XC58OOaN5tU2Xg4eWk9gx+GG92euC+i569JQnoRpV3Ny3HZDw1Y6Gtemw7FuqylRrj+rYP
	UPzggxvQLNZLwPc7yO3Z6MxYbtikwo1adJErnIft17msd2JuM4OkslTFrifSTskgek4oWhwb6vU
	AIXQbDyBwvrxKnEV5bFNw1uaJkjf/rcGgud0ZoLsNvkYlvys/v9szNk3Ed90kZZpuWgJ9nU3oNW
	7t8Pjg5Q2qPHWslZnFISBz5yGyHLMuat99Tw9b1tHeVEQwlVv7jsVmyxTN+OrfdaweXJ+1fNbM1
	V8VpuYH5S6ph2RZErjlPSOzKaTjnH5cwHJjLib04bTQVUCsLLGO04Z9zdzWACcv7+cIr41EDFyk
	RQNGKHQcIvcx5XbXWFFs76dTOejRA65QWISejqUXEUSRUcNMhrZNqCVTfCFfMblJboDNHUxuvaR
	Ek=
X-Received: by 2002:a05:6830:640d:b0:824:e29:e00e with SMTP id 46e09a7af769-8661cc8ee3fmr651927a34.20.1797391749234;
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:59 -0700
Subject: [PATCH v14 02/13] serial: 8250_mxpcie: bound the RX trigger by the
 hardware FIFO size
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-2-5236b215cfdb@gmail.com>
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

If TIOCSSERIAL raises the configured FIFO size above 128 bytes, a
write to rx_trig_bytes can select a threshold the MUEx50 receive FIFO
can never reach.

The driver checks only port->fifosize, which uart_set_info() can replace
with the user-supplied xmit_fifo_size. Check the physical FIFO depth as
well as the configured size before writing RTL or updating the cached
trigger.

Fixes: 4412f9d0df9d ("serial: 8250_mxpcie: implement rx_trig_bytes callbacks via MUEx50 RTL")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mxpcie.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mxpcie.c b/drivers/tty/serial/8250/8250_mxpcie.c
index 0a3fb63991c1..3be75d2da1e0 100644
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
@@ -261,7 +262,7 @@ static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
 {
 	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
 
-	if (bytes > port->fifosize)
+	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
 		return -EINVAL;
 
 	serial_port_out(port, MOXA_PUART_RTL, bytes);

-- 
2.53.0

