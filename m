Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930929;
	b=t9NDzfKwkP0Z3zFwpCyOfPaxNLymhW5sZvV167nvXpbfQg8jU0ngYKGi/lh5c1hMgbJR
	 MfPGyHWrSfzKtEa8es4C2rLtch45WGHXpvNZQvxrSky8ZzaOqTOMlR/BbBzofGhcTOLry
	 dFB6aq7S1BKG2Qyn0UJcusFRnghmZ2zq9JUSDAcEjq0NxC7vd1xVMAK3XoTA4LLyRizaF
	 JMN9HsFLm/DEmakDx+WcdcBclCuSXtcoBFW2XDrDi7bgLNbyHnwsWgfUkjov6SndiwM9A
	 1xt5wS4vZy83Be/J3/IXXgosp76i1/7wEac/pU2gQQnoArAgyISgIHaAUHOqoihHIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	b=ZNKMH/ePiD4Lsxfb3ro1/fa5+kVii6sD/VLytS0bWj/rXXNRSrY9g0TjgfBYAC7o2d6t
	 OJaUsGqQhLMmY5FgMr/J9X3b1jGIRXGLG/S+7WvPf7mXap3kCvCymXSxGBkMZtfLgUxXz
	 Vd6G+naIVT2i4texlDJm6UWBcx2gX5DAvyzCilcZZzLuf8bUNBKVWo+RHKT/7aGDiqv65
	 7bKBKn41mDBsiOlEVGZlwfy48UXEh/DPmQAIQsnBbSdBRH35P4BQrUHeJLfEysXf9BDM9
	 jFZa7vb4CjPPjCbI67LPtfAJO+rsIQFHeJvM9wwlNQkvHxyRx+NkLkF1fxYkgKiibmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907D560A2628
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 19:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907D560A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ7Uj2w9
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-48e94879f02so11197fac.0
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 11:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=FZ7Uj2w9vmUgtccmJLR2fbZTH8apZi4PY+zpzE1IMTpcrvTfxeqC4C9lls/0Y4j+M5
         Dsml+UpXiMnxnAzX3ZBUuciQaXjAwYLhY+sUa7KRVnMN+L9jR3Tp7R8VbPgv0/hCO2dw
         TLiNCKVTYjoK658Owm1pZqKXi96hlVi0lHBwKFDX2R+MnLuIDvWb2M2hnAUYwN2s0c8X
         9IB0nptrrUIafYjeVUIL82S47hrqYUVavticXz5FzwcnmnocK6vnagvn0U8knJdPe/F2
         hcmZVIBvsIbJivMkC2BXozeaDIqyTu9EQftYzWxMKQjWjunalE9idLFMOxTm2X8u8ISc
         KA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=pATZr2aBsuJTNyEn8ErrWarWdsfDRQ1ieyK4PP9a1wEzumkWdsWqo0oQ2CZUpM/e5q
         0rUUIXkDALfO8Vq44xIB+G+0ssDs/Ps+W0HShyILUoqGdiOJDI+9/ArO92rDajBq1qCh
         8+6n1KqEyJjU0aVh/59JdT9agdlUdMtTzYk6V3BoTyw8qJqGl6nQV5tkLC8pjQ2PpGx/
         tRFRQXwT25c9PsaqIgSvrmWvfwgtrxrXGMpWAsYLX5RA6ZJbhDki6Y9RERQ8HWWCzJqY
         SguLJk5W8gVWyQH2QJzCOLNuyjqGh1Af3WR866GFgc9k2xPSRH82SOsgSCFCFbDTV3az
         JsKg==
X-Forwarded-Encrypted: i=1; AL+hErFr1ZTFubTpfA5JqYKIPAEqeFxCurUGVo+U9Q9hIFf7g830S0Jdo+UskDU/rx0K8lw97SQF/ozhAdWBHkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n/o9MqEuyxSDwSOiSHLkZPkwIJKPduQY+y6J5Du298NCJSiOu
	726+qKsX2JK3gu5oRziJJoig5fdfRe4H4rfgo02uyjafg/eAt6C5jgaM
X-Gm-Gg: AZFdTZdjsPg5pvQONmYTKJ7HslZt1QzUT1KZ6GKHtm6WDgtwTG3yw5RaNVt6LWgtRji
	Unu3mk51IgKN7QUey6KCm30QxFTnAzvINj1ghaIhg+ACan16gM2uah4N7y7mFXn+SocPyicAgxh
	gqegp4CSNLHRMmDC+HOTVGkmx8fuV2Qh5WP93kBhDu60xSeoQS7j+mOo13I5+dSk2YbDCwisKEm
	K/z5mcc3fM3yIZ2c38BHkIIWR6PNcf+95G7Y1zdrlIfDxrTRZPE81Iz29uu65ss8o0rc5MPxGC8
	Kn5JHhwsDrJn1aOLe9Orkvwo1WIslELf5/roDYFe86aXSm8kEQFX09futx4NJttAz4QhaQK93yh
	vFFX/EseHBBCIKSFDWL08kI6GXfBiMHrpboyDGAyZIMq9bu1F8PNZ5aN96t+dONQ7Xgxh2z1pr1
	Q1ZPdCgGnrcBHXVgI9hVMM7saBQW3nUX7DogQerGpGJRiO/+C3ZZcmLq7uZNDdIVQJVIt7Ur/uG
	xUAyln+DucbozRiPcqkF+gIFDbHkgfCfh3u35SG/isGR+S1libll45TlAu7tXcx6g+G5LW+V+Tr
	9wFLn/Vdjwcy4yEi7VEsvIQYWEeS++Lk8bGKlUFEClWf/00a5QSLBwgqCkyiRnniq5q51c3aisd
	XoBuSEsgSNH6QsCrseLBBgc7KcdYaXCsN7GSq6lhue7F9uOlqIYsbUKKL9KgsDTDO9emg4/hvG8
	OWL9gs0k0RPa70Qz60oQ+efeJcYVQRzaL1gYbvunrPKGaryGfxloPJeBn7dxs5bHPPRDWfKEsCq
	0OuJA==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

