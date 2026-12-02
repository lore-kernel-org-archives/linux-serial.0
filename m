Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229297;
	b=mSFyGdhBF5SG1ixL+p9sWa5w6+CeQX5RyuOKwn9/moMms/Iss0bvtzWW0ck19NTSPSmP
	 NPTIDHiajLETC75/ssL+YqV4Nnb4KJh9gS63rQyBGEyf1dCWRd1lwXXiFqyosmdXiutuD
	 8/3W2GSlhKwu4SgQ28IRlk51kk5TnWWvT0ZuVbAr/LIeQjpIhIx1YrxcyTy/5vP9MGXmC
	 /fzDcYO59l3jHW2GJ4dseRek7AQ8LJ44CWPGchf9ffhfYhEPq2K0/wJ/ZhMpc+6XYQOr8
	 tjl86YwS2Sa9zex1u35QbAh/3buYkSx//Otl60jBAjHKer7xwuaxpOYPCpTDNDGE6qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
	b=bvNkmxA4yt2+rTOdobFtoXfi0H1ltlWxFtizgRAaNemEuN9wIB64cmBJCiPwHjBbzbuQ
	 rvuAoOwguY48KqDFjzqriUjGVMwRflh9fB1RyaQ5c9Dbt/jSkQO+Ayl0y71lCSqsaldGi
	 8F7bV7+wtTIo4zsuE1AMM9EMp4yWpGlqgB5P06EUgsvLLBqF4+MiM9sZyHVOQCHNmw4E+
	 Ym0wtUBfhyYC9OKn90HvjJbd7iTHaoNR44tDIN2+fdYcB8v65c13DlKQjRJmdcBvHkles
	 mg1AaUcJfp6/VsoeiCMMwOEoezKClNNnsJiNe31fxf2AxJfFpmqJXjV6wXIQBCCZJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yjs1O2hT;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A2B606A323
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 16:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A2B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yjs1O2hT
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so11066108f8f.1
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 08:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229295; x=1796834095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
        b=Yjs1O2hT3oDDoLRQRMXO02Lq2YQa2m9g/cpJ00heEibiMvuHY8dt651hOYUVFvxcV/
         TWOXdr+8NX4ctRrK6+pPx/ufz+RBGdBepgxmx3UEjep141VJXgd3UgwHf7nTKuN97JE0
         VvlAduCQwOeUuvkkxde0a9Z4FmdU8Bk+RSnX6h8rLw+br23D59GPimWqCAru/YinDUo9
         5rgTBSayyPRqAGx6hFRbE0QAYW/LEYokvvprOveVTJbjY2V5eYAqN0BuiqgPXrIHkKng
         12/lurh0DRwuTxqvbiTXEtznUmqndk71F27EZR/9df8ijHtJkKSrbmrXWf45k3DxcBAP
         65Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229295; x=1796834095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCslCcYXS624EIlYPleShi3LEPIu5A24uMvuCKnSpfc=;
        b=LbPjB5CMnEH0xuCkJO9RsLIe+ixOqpqpJzB7iH5NlVcgvYsB6vVscYQ7fZS+4rJsic
         lMNedIfltHWBksjEaFxyO+UEIW81iJKYarMxTaNy3JZiuqkx4wF04KfCfjNiMoEuFNq+
         8GPZLULTnW7Ex1dIDrVCrij0UQYH6z3eDsql+MRjseEB9pp7UBjNHpoLKuqdMqpPT2sZ
         xKyACz75xi7irY1VdrSY6k92qNkovFUABnGLbYbiEaE+2W6fQ6LQgFk+LQP3EK7gduSm
         1QS241+nTdFkd9QWtiBSLOzIm4emaYMH0UqWHHJR5EcTsNMJs36Yyghpv7n3Lr4nHuo7
         uJaA==
X-Gm-Message-State: APuU4Z8ys5VBxajW3eeNWYiIqOIy24nFNctPj747V2LoSBCWn6mPuOEY
	WyVucGGQVoyA/8GyOeJAvLaMPTzvW+YtOfaehQ+SZCJWpbsYtLzoKIT8udd90w==
X-Gm-Gg: AZFdTZeTOufgTngds+uXGVFSp5mx+npch3OqdhMbBW1zm5Ftx1WMoEV6WU2FfWHY/8o
	k4S3VIQrc/0mrdWvYeZgl+PK9BS6Y6WYj1beckUcoBanHM53RLVxtHwFzHfOHQzOWHnOCOSRdhF
	xAgHwaqwwo9n8sem4s+3giIuka3WuRDfXL6vy+sVB8lTmJF/qNqIEvri4mVhte/4YK2JbBMmRCn
	+SxXWi+d1xCEX+VbvRoJYNNvxIvR9TMiBEX/7AV6mXxmt6UXfjT4/pBKIdVKhZKkIHh/ZXBQ6Q2
	J+W9ylWpzVm3labSlUdE2i3B8UIrTVgU/FkIdi332mcJxeLwYHZXst/udCNaoNF4zWsCyVcSoWQ
	zy8LEYlCqO248YFzg1UXqL/eQWZmdsmlTFjTCGT5p1PBSq9zhuFiIT1pHY1UwDQFxhZIZVavzbx
	Jj7nYAezmB1uHf83a5ugat+pG+TiYsjGf3Rf9G6c4Pd74ppPSe1P9P1eiabJuFPXtNGZeNzXK1k
	wovw9GYYPDAZLGyiOlgLu+XZBwqu/DEz9C/XciUgrN8RY7rerDG1MmDlDOCsYPNydd7lVhkMaat
	rr1WG5kx41u6EjCpS52qgIptFDM5sczAs+WpODpm7i8G8SwzbGlMep8IEu82pMiW6Cyhg+6GpaT
	H8rBF+yt2
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr91356329f8f.53.1796229295114;
        Wed, 02 Dec 2026 08:34:55 -0800 (PST)
Received: from PC-2635.irisgmbh.local (i577B6E91.versanet.de. [87.123.110.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm74460383f8f.17.2026.12.02.08.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:34:54 -0800 (PST)
From: Michael Glembotzki <m.glembo@gmail.com>
X-Google-Original-From: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	s.hauer@pengutronix.de,
	stable@vger.kernel.org,
	Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
Subject: [PATCH v2] serial: imx: disable TX interrupts when already stopped
Date: Wed,  2 Dec 2026 17:34:25 +0100
Message-ID: <20261202163424.698658-2-Michael.Glembotzki@iris-sensing.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
References: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On i.MX8MP, watchdog diagnostics captured repeated UART TX-ready
interrupts with tx_state OFF, an empty transmit buffer and no pending
x_char. The normal transmit handler calls imx_uart_stop_tx(), but that
function returns early when the state is OFF without clearing
UCR1_TRDYEN or UCR4_TCEN. A still-enabled TX interrupt can starve the CPU
and prevent the watchdog from being serviced.

Clear both TX interrupt enable bits before returning from the OFF branch
of imx_uart_stop_tx(). This also handles stopped transmission with data
still queued, a buffer drained by the transmit handler, and platforms
using a separate TX interrupt handler. Keep the existing DMA and RS485
handling for other TX states unchanged.

UART and RX remain enabled. Subsequent transmission can enable TX
interrupts again through the normal start path.

The origin of the inconsistent state is not yet known. This change
addresses the observed interrupt loop, not the initial state mismatch.

Fixes: cb1a60923609 ("serial: imx: implement rts delaying for rs485")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
---

Runtime-tested on i.MX8MP hardware with an NXP-based Linux 6.6.161
kernel. Mainline has not been runtime-tested.

Changes in v2:
- Disable TRDYEN and TCEN in the OFF branch of imx_uart_stop_tx()
  instead of handling only an empty buffer in the combined IRQ handler.
- Add the Fixes tag for the commit introducing the early return.

v1: https://lore.kernel.org/linux-serial/20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com/

 drivers/tty/serial/imx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -415,8 +415,15 @@ static void imx_uart_stop_tx(struct uart_port *port)
 	struct imx_port *sport = to_imx_port(port);
 	u32 ucr1, ucr4, usr2;
 
-	if (sport->tx_state == OFF)
+	if (sport->tx_state == OFF) {
+		/* Disable stale TX interrupts even when already stopped. */
+		ucr1 = imx_uart_readl(sport, UCR1);
+		imx_uart_writel(sport, ucr1 & ~UCR1_TRDYEN, UCR1);
+
+		ucr4 = imx_uart_readl(sport, UCR4);
+		imx_uart_writel(sport, ucr4 & ~UCR4_TCEN, UCR4);
 		return;
+	}
 
 	/*
 	 * We are maybe in the SMP context, so if the DMA TX thread is running
-- 
2.56.1
