Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790626;
	b=HSv7/GtmtX9YTp8+pbGqNyZzC+dVCzXMfTO1F/umheL9ZbZaZq09yYAuLQ4YhnrIBMEJ
	 95K7c/G2CvIE/JINLG7M9/4kC6a2PEQsUAuzUtLz1IOmeKSeSDpfmqP/3Bp6JuCjfmqvC
	 pTTjEAQr4ew4m/H4fo6Ks3LnQjs6R/kmTXL6J8lvs3sS13SG4kY/+r6jk5OI8aH2IX6J0
	 Yp8PfxdyuZrjRR3HOMWYFoxdcArK3KxtaWB+lgm7HaE00bLmFGGTX0fxIRq8eT/VXzRAM
	 HYjcfC1/BHqiAVouIG00uAxSqxmgGs/FYUGpZR+sYsGSlOehplAAf4xTwUTQK+axXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
	b=bKA3bQt0oUEMauz8mKRU22DUVzJxuWUY3erf+mZNrc2S6b97L5k/gb+O6Q8q9p7sCFBD
	 68UbE9lJrBFyTgq7aWB1aQERCxRFUmPuNbMMTOB9g3+McM40We1gDXP1olPdCpl/5T4fP
	 Sk7smBthM9pMXc5uWQxQ1NcB3rdIhlW04b8rJOaYDDdAnOqpxQgwL8rjqa3AxHyX9bJlo
	 k1j1v7olN8OzM84BUtJ4s2hoQBOGqVkiStOq+BWe+QX9jUG4Lk7S20nx4rB7liDjk3eHu
	 ue/7fRw7E2nL4N4GuPSHFH4rV0gicIJ5Vvk1J6NFhPkyLxQCaieXUMkovD7zlSaSgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogkZxV9F;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079E6606A684
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079E6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogkZxV9F
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso72738771fa.0
        for <linux-serial@vger.kernel.org>; Fri, 01 Jan 2027 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790624; x=1799395424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
        b=ogkZxV9Fj4yolEZ1/0Sha+lO2FYmOU6pKlGM+/IOvGIug1zPx2nJ9ufhEu7rW7x3nP
         6lrplqF3z7XBeBXCB5PsvNB0iGD4h94GhGhRWcOLLy9gUCIRshPIIA8jQa3CEfLr7sWO
         o1kf1OfoC2i1dOYQi1vbpS4Qz5HBbNagVmBT5EjRhQgET4h1reIjDFEqz/xehD4KovWm
         pFRS1E/SOMRCNbXlznDpfzuX+4AXeQJmsQD3OzT7Y3YrtPaAfc6gW/yx4hFWbjjZpEt/
         xBrGqslDC+Low3FFuR+0Apla0zjsb5LmWhvTevc/XbmwU7JEU7PQyTPGwEjJ5JvafZdQ
         dcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790624; x=1799395424;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdKx/1cnIyvUDbl7bkzb2xl49ryCrLUQevOleLiIYgk=;
        b=r1xUfLX9RlM2FV+aQyg9FPRD8YI/xy+L8JBo/oFL33ePzpPaCIHlHlWwH4Oy+PS9Fz
         Hp4bARifPaizE+mFH+7fIK8EIG8CHv5OCCN8GojmNp44okJrhh+DabykIUETMUSXhcgB
         XDTZz8PagHYsgcKHmKFJAJnwGo/1r2jOUEqxz+klcowCrrTBcj5w8XPLmNXB4lrw/724
         +igE3UtVqUYGIKbLU7wRPLleEhbQkyFjV2jFSn23HHDsxwnNZpeF3Q/+Harms91bcpu0
         sRuSpr6ho5UkTSQLPI0eiq+WuXDEJA1okEP0y6RPzbtOmoCeyurUXo2QJEeEBHj4p5AV
         aQaw==
X-Forwarded-Encrypted: i=1; AL+hErEN5rvPYH0Q0Op0reUC5lEwWT5NCgp1NFnVDpVkGIXP0HDLbMHXssu0/YCosKA+hq3clJKhDbiDV2B3CJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx1QNTZtsfZz9gaSgGzWtGOISiv5YAieCfpIYleueMd5gaxK3Z
	+RjS88t9fOuHbvCuPTIo0YegK6kihjC5/xUbXsJ2I3qoccaEByYb+PQz
X-Gm-Gg: AZFdTZcUnSp54t/8Ph+NPIYHR45RubBtWOYxLROo9hnY7is4IJGNy0/5ZJJ7ExTN8PG
	nTfdDPAsNcjM16gty5PzvOqzBkJEceAAtG2UsEczn7Vstwu2Hh0C2+awa2LaE5DcxUUXgrXuw+W
	XkXafhzR3UC3I8NcmidwJLeWcWzerCf08LIoU3FVRInO/riUQJxMekV6FW89wbK7VAx0WLjZdI8
	qb27ke2rm0NpVtuSL+6euMnqVSpsob2yuo8E4fhLXPEPdyABB6cJcBgStL++eiWCm0Yj2sQfwGg
	R0EXu73z7kv/wE1Ayv3Y6j3JECZUCvg9COAZI7mwhdNsrmpM9aCzzgLY3n4CAU2CrxPZJD7qKx2
	L8R8utc+FuFbLAP4fADWfbd1c1Et55ukizFatoMOko3HVCxjV9kP23+VeralxgFBrSzIEncbhSC
	8378sgrCQrnpUBzVcRLV0muupZZS57v1bm1CUUDmAUQP+p5CX7dkZu7V3pNIXaQY3FDcKFa5pW/
	GzUD+m02DqydQcjdFC4uZ9Mh4UtygWTRcklwU7PjD/PRj0c/WNz5qHs48zHWA09j9VhHyNVK3ed
	gqU3+7/5g0clZ0MDzRu7mLE3e1q0NFGm23nvCAc6bZFmlMKV/5M=
X-Received: by 2002:a05:651c:a322:b0:3b0:2810:8c51 with SMTP id 38308e7fff4ca-3c253b5a7b3mr63277481fa.12.1798790624023;
        Fri, 01 Jan 2027 00:03:44 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:43 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: jirislaby@kernel.org,
	gregkh@linuxfoundation.org,
	linux-serial@vger.kernel.org
Subject: [PATCH 6.12.y v2] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.620-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jiri Slaby (SUSE) <jirislaby@kernel.org>

[ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]

omap8250_irq() is requested in omap8250_probe() with IRQ_NOAUTOEN and
enabled only in omap_8250_startup(). The handler obtains the port by
serial8250_get_port(priv->line), but probe stores priv->line only after
serial8250_register_8250_port() returns.

The port becomes visible to userspace already inside
serial8250_register_8250_port() (uart_add_one_port()). So it can be
opened -- and the IRQ enabled -- before probe stores the line. An
interrupt in that window makes the handler call
serial8250_get_port(-ENODEV) and dereference a pointer outside of
serial8250_ports[].

Store the line in omap_8250_startup() before enable_irq(), so the
handler never runs with an unset line. Keep the assignment in probe
too, as remove and the system PM callbacks rely on it even when the
port was never opened.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Assisted-by: LLM
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1791873876.git.jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ jiawen: Assign priv->line before 6.12 startup accesses PM or enables IRQ. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
  Restore the exact upstream title in the subject.
v1: https://lore.kernel.org/r/nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com

Backport validation: A 6.12.123 QEMU fixture observed priv->line set
before a test IRQ was enabled. It did not reproduce concurrent open on
real OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 7a2cb61666ff..1b83d951138b 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -716,6 +716,9 @@ static int omap_8250_startup(struct uart_port *port)
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
 	int ret;
 
+	/* ISR and runtime PM need the line; probe sets it only after registration */
+	priv->line = port->line;
+
 	pm_runtime_get_sync(port->dev);
 
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);

