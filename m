Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319429;
	b=0LZq+8r9COX6g7pEhee164Tupzb6BYQAPZtRBTBI7Ub3sKJxIkBBs5G3wzdlqdg8uecy
	 Awfzuuyd5DVoUGXqBr2viH1u3oAjFP8d6sDTLxjaOVZR8HdLbccRMhU0MfgqvJGA8GsKc
	 LrEtvQmIWgeo0CSsP5tjaL0kn4Cnr+3o79EAqKBvloba5BxkjmSP6JJeGde28wBFLkZio
	 yHx9et5KKvuq2AJDg7LxrX6eVYmueadb2bRJYcLZzqiDQn92E1kH4L4Y6VHRdB3H24Fql
	 jWCMlilFOBS+O2MM3mvY7eXS0OoBumt+tVI9eDV50yCQ/EglLJUgGo4JPxcc6fPIDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
	b=ElHgK0oDv+tf9kjXQ6SICOeFXkY6ZKyI1jWJhUK9Ig2/+xWM1WJ0dhN5c3UgGhPQ4o1N
	 XM5vo8vIEQAaOmYae3vO1MpR40eLz0XS8U5Az+0BBlWq5/mFKg3dcoxMGbySJieIG/y/x
	 8M7H0bRDHHaKk5HzL23gpF9WJoryMQYQtS82syTdDBARZSwTOzfdK6hahccQyRKqJc09l
	 1eF7cR0aXe5IjQXD96u2qOO0lvvMhZoCgMza8DGYFRzRZlF7yWj2pTb5isXcbopa1Y49I
	 BQs0HV6h27gztgxsgNQ8osX4OrgXD2BdvQPfCbHFVWDQfL3OILebCQKGzkdi5zqIMVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGKF8oBL;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B35606A31A
	for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 21:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGKF8oBL
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f154008758so1358953f8f.0
        for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 13:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319428; x=1798924228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
        b=CGKF8oBL5DLhGrmAYMDvkovkFJbzBx79UToHamFgMcxEGs+RG7HhA5zA7ictjBOdPP
         AbhCoPbpPn+5ibhtdT6KnOuw9VDclRgebURb80V/gSUmXe1tPh4EVCOgxOGGpmI4he7t
         DfXikTmh1ua1zMUa7wAQzHPhiTW0unfpFJz9rA7OYqjbFpdNmRdt/djevXTYigju6kt7
         BPZt82cUFm72CTyTrpXRVDCsyXUWnhnWK474teU31DOy0rMT4Dx6Hmypj1+ykV9m0s+c
         r3+024KzFg7FFugDITDYgYNKgxmCpTMzSgo948un5xceYf9UzIshIZQDRUZYE1R/oIB0
         qUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319428; x=1798924228;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+JpY+BvksQiN4okaYh3svqnTbiHEF8a6LDKbc+q0Fg=;
        b=BRjycQ6g9jNx/2drTL1ihyz47NU/WuNnr+xo7XE3eNdvbAcPCCSheRcbizx+OBLwZj
         Agx9yYXcYWij5ibvK4ApVgWhEbGVQ4UHcpovTTNI4KLr39dc0PHAKaC0scpxcpyobQ9O
         hSqc9msjn7LI3Ef8nIXjqTQF/WkviQ0QzqN4vyaakmtG+JwYO2OcuNxxqoj3pFKzi6r+
         2bEWd1H3PsRaqG7y9FSGigbo0ynv0WgpMUFrGQ3xhwmVqPs51EhBXaC34gIbn0QpLAVH
         6AfJJPnKdGXi5B3BLnqcU82fM2R5rVrKwCyeLLwsJy8BYS0iYEOk0MaN2xx/GQiiTlL5
         woyA==
X-Forwarded-Encrypted: i=1; AL+hErHXxwFXtKjuUIhSaFxkI/bdMvbbNfLC+wBL5ak7z13gchX0x9Jo7N5yu4w2XVN37i1f7DfHt+uwST7hDcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXldvDM8MCXCq5Lca4eZ1cESGRSUH1VvPSMjb0fT/Gnfir97Ie
	5iK4ogj6JmJYeGoRtAylGD80dWeP2t8QcXpqfbI2sB9WuRCludwvQIm9
X-Gm-Gg: AZFdTZet5cDY6LEppP5P9CZCQ+zgSnUOJvs7mOn2Vd74q77FknnD1WKOcphsIGz1C4a
	7wERUPb/e8m9732Iczc8yS4lWai2wVrQbeL2HrFtPCx7XPgqfY+7LaYbJUNjmo4vIDKMvrmT+wq
	L4Ph5m7ULHI+8YCaskZQWJ50AjeHstuaj7T6jIr08VwH899V8QFz+9A++6/9Qr1zkDFyWdYYP6j
	ase6kls1GW65jbs/SqkvVkVbvamrwY1KVZh0ogI2lyLOlFdD9G6ruzJ09nqLMmPw+rBQ9on2ynC
	JoCnIjDh2a+OmH5LqCfOK6hyZlIrlAhHT12z7VHzEdUu5qmrB1Bau8ms5eWE7gvGRrEi43TTTJ7
	d7Uw0ilxWpPZamDaAnL33y3M7OjCyrQJOF/eAB+zYkmQHCSXvvQQ5F7mpyFmO+I7905iv5cz6QK
	qeJB20PvWXo4/uwMFUQwG898qwCBcutPoUAXEMgul1y3/a74jUTRjfL8+1vyi8Mye6GU/N0o9n8
	QZMxLO3xqdi4lUH6vqmg0c8+nkY6RorUsGC6FfhLtEHHTrEH0ShUKtrS/jNNt7BAs8FxMVHH810
	hmDxXVnu7LbYB3z/TCBdtr+yRn8s3LOzGiAAL1ZnkbjSHBSqJw==
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr26225124f8f.49.1798319427451;
        Sat, 26 Dec 2026 13:10:27 -0800 (PST)
Received: from TPE16G3.. ([37.142.158.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm51158093f8f.40.2026.12.26.13.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:10:27 -0800 (PST)
From: Vladislav Perepelichnyi <9884070144v@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Karol Gugala <kgugala@antmicro.com>,
	Mateusz Holenko <mholenko@antmicro.com>,
	Joel Stanley <joel@jms.id.au>,
	Gabriel Somlo <gsomlo@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladislav Perepelichnyi <9884070144v@gmail.com>
Subject: [PATCH] serial: liteuart: Disable UART interrupts before request_irq()
Date: Sat, 26 Dec 2026 23:10:22 +0200
Message-ID: <20261226211022.302303-1-9884070144v@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel fails to boot when the UART receives a character before
liteuart_startup() runs, if the boot loader left the RX interrupt
enabled, as the LiteX BIOS does.

The interrupt fires as soon as request_irq() is called. At that point
irq_reg is still 0, so liteuart_interrupt() ignores the event and
returns IRQ_NONE. The interrupt stays active and causes an interrupt
storm:

irq 1: nobody cared (try booting with the "irqpoll" option)

Write 0 to the EV_ENABLE register before calling request_irq(), as the
driver did before IRQ support was added. Characters received in the
meantime stay pending and are handled once the RX interrupt is enabled.

This bug was discovered while using the LiteX framework on a Sipeed
Tang Mega 138K Pro board with a mor1kx CPU. The fix has also been
tested on this hardware.

Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>
---
 drivers/tty/serial/liteuart.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/liteuart.c b/drivers/tty/serial/liteuart.c
index 021c69f473b3..22efb0213804 100644
--- a/drivers/tty/serial/liteuart.c
+++ b/drivers/tty/serial/liteuart.c
@@ -185,6 +185,9 @@ static int liteuart_startup(struct uart_port *port)
 	int ret;
 
 	if (port->irq) {
+		/* The boot loader may have left interrupts enabled */
+		litex_write8(port->membase + OFF_EV_ENABLE, 0);
+
 		ret = request_irq(port->irq, liteuart_interrupt, 0,
 				  KBUILD_MODNAME, uart);
 		if (ret) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

