Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477280;
	b=mDAnxZf214c8BN6Hsdby2IIE2XXGr211I8aOUdjYBY+zps1w88z17bxhYFhRNuzFzUU0
	 nCSg2FKOJ6VnK61JiFOQ2kKRqI+Kq+vtLQLq7mydtWYx3SOcfJO43KkV0WZKjidywNqMG
	 wLfmmOwove2sgYMAwDfjNodQR8jsnsGnj86+kSao+XekR9imVvZZrh9JgdR/EtGhNq5nn
	 JX4XPfmZeNKBWzhVMcCnM5txJMabsqE6rBfv9jtHTcuACPJZMB+cyNvMyZ51mRCRCTYFn
	 Fwmx8bJt5bdsTbNd+WS56ldRE5A4a/o1+nIfuCpzilcC0N6vE7i2WdIJ60z6lO9n55g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 Received:Received:From:X-Google-Nh-Sender:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
	b=WBf035kdxV02jISUi4Rf4/WWAh8ay/3PbPhAjUY6KMyQOLflHfLn/nbg2mDCcJqog5bV
	 oKu4+y0RDCTSYoDEOOLJO0bHxjZbEOTDUZfDYVRRiQt9RqR3l7ao0OiKCVKUi+XDYWzmA
	 r9s3Heq8deE5D4y6196RKKoztxfqvp+0ArJo1zeDST1AFDL5M/wJgYtpgA1a5y+8qOEhw
	 J/OC6J0S6wYOj3uPxaLd1hbmYQ2cLXY4BsuUA43Vu/IEr8d+Bc2HPUPMst3hpDZFJL4+6
	 OOkS7+hJeHP6IkPbtpPC5UodGLzMMet6gznVVmptqxWvL0iy3Wryx6hzzb3hS6QsvtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHXN9pdf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70964606A335
	for <linux-serial@vger.kernel.org>; Mon, 28 Dec 2026 17:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70964606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHXN9pdf
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-926613a5cf9so15456356d6.2
        for <linux-serial@vger.kernel.org>; Mon, 28 Dec 2026 09:01:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477279; cv=none;
        d=google.com; s=arc-20260327;
        b=js8cyJFWXNBp78f+6LwtmE7zQvAdvANDHjRk6kj4tVej4nCLEewG3OWjSd+K7yAIVh
         QI/nMJuf3h1zTJpzqJi4ndWoBrWdB1n1F/Rx/i6vvHxIkoIyZ+hd9FJnAubE+QnvVFIP
         BIjeTWG87rRE++BUDPVbs8oPgfbZqv+I77GCXuh/bouPJHojuat50ivwJmWVt3FwNETA
         sLOAcRIfer7kVKJmuCRvtKvXlJG+F2PiSBGNggsJts6N/TNA/LTVlFdo4KwAjStmOrJt
         190mMznPFsUj8Z5BrU1p5F/qkIYQCifEKg5QP689jRxxtUWWvxphfGywySh6/tn+5rE7
         NNgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        fh=g7rB1LMowiWussOmLwMrDXN6mGnBV+vvBC+LT8PUb7A=;
        b=Nd757T1I4dZuaUl7PV2rpe0NzrPg6fKue6DER6o17/Sl4unO7ncBJ99OKQgXyAEC/u
         ZxY65o3z+nnIrljudJbi3P3xYR6aVwSoB/QuGNUYY4peUrrv+KUXkq9cpmvL06myymPx
         U/TDeuvgcbywkI5sz7oExvDPEUjYUdh9ulMXwoQsH+3NPMvLWUADBwBSzh4VkeHbzYns
         mB7Z0CimsH7cI26YAwNnfpoyoBgJnisV0EKlRo3huT7tj+IYJ613mOdC7NOOgLvA4YwR
         2w67q5BAVpmMsM46C1hSESzhy/x37kLmhfEKxxP/Vcn3rgqaPbO640tHEQPlh6F/G+Fb
         jHcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477279; x=1799082079; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        b=EHXN9pdf9/DmK1rNnQZHyxuaFeg2K9PWVHW1DAQLKGZogrbSWxs+If5vAz6n6+Xd9O
         CzzlaCqcWzRboWMk/sEOe/yRRK2Zdx7GEbhCDy4+zK2g5cd7+WGk2lUDBdyi6drJcHIv
         3umms5WIY41ckmRWUXdm0Zqo9jI1S+9cGVx6tIIVPq36KXoxxo089KtkFz1ofnawNrgp
         dC09RRE/xDF743zAjZcrchyAgN9kd/0LAKAWdQtwNtLEvJHqsl+D/bK9RYGiNbYH+eDT
         sDMyIDQkNGhA6Ggopl11hWPB52lPqcLZJOZ1RknCs3024FNDfCcXufYK61ybuGCNvMBd
         UEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477279; x=1799082079;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=opPpkc7FqQVsa29whoSw6LF+wKuhl21LsJYRA3b58GU=;
        b=iImOLaZcKm+WGKwa23xvqB39hKuqNOSq6IexY7YP4UzkPUFIF/GL0AzMUGzUMYCZ+A
         GaR8YDw2IO9hmxy7hOn8slG2WvUboav1m7PS/CwyeRvUajndS6FkrMOQyY6DfcM9cWf+
         KOV2R0fN6OEfh0sLezre9p5ypZEWDxrUQm0vUXMr82qL8oclLDJclXG6xj2afBuMq50t
         G0pBrzeKDzwZaVtNOwvuB35dYbgx62WISPvyRrDaHXen8TjjvtsELr3QTOiG/qREzfzm
         V+NhSP3fbGqNKZwUmSPMnM5ve106fsFQ3chyP/sj4rAeAayOc4L7vxmrI9LuRNsfQ6vY
         lgBQ==
X-Forwarded-Encrypted: i=1; AL+hErHJnFujn4G+gxcBDDd42VuFsbuXG6RVc26Rd735ranIy/scnRrdex8bpmOIPmtgeX8GvM8Z7QuHmlpRxQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeGKFaUMaqCGxl17sYfaqr3DREbTZZ8CanoP7d/wUEaj7dvV+p
	Ih3+4Gi5HANsruAeAHtc0IuqJs1bMEn4KvP4KC7ASCPgKlX7DZC+ukmnyn5N/Pa51tXuZHoJMed
	TPfJTyfj46C4F6q8IsSHkS4rJM+ftciM=
X-Gm-Gg: AZFdTZeQmCubS4q9uoebIbDqcR/F+dJEcO0pANQDkb/y+G/xsguRvScEcUo/irKVjqz
	4J5oQT6UvnOU2HdOON+seKIZyNfSvKUXdNS/8RTZlQEmnEbsw7Lz1Nluackv4YjcFLVuznQnKM2
	Fqb5pRnzX10oLyV4b3ARdBoPcFewiKzGTyc+QFeIkZbHBo35hhQYll8LxlkatWicPnZmvc6JaZ7
	vMtRzzWnIWE8UUv314+VC4UWX08DuusbeBMLUGL13l7YKXmIQB+bYga2Y7sZysnCE/t2n/B4ORD
	zIP/vpQMctIZOowSgIliP6kLVFIcmfoeiSzuqj0NuZxiaHp/UeBKGlQV2WIYg5DpDZtYQHBKHL6
	GuXFCFKSbzs4F28BHG1u98byzdKrAobLG4X3pDq7kcx5gs84R+yQUxcNukyw=
X-Received: by 2002:ad4:5d48:0:b0:924:41dd:1459 with SMTP id
 6a1803df08f44-9249fe66181mr347461446d6.36.1798477279369; Mon, 28 Dec 2026
 09:01:19 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:18 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:09 -0500
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:40:19 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:53 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:17 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:06:09 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:00:31 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:55:39 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Up5zcnsGlOqhP0atXIuShox7YimGwwlqLdR7-qkkq6wSv3FS5FK0gcujlN1rX_ocm_zWwRIbG_WceN8UV6mua6oV6T96tjTy4KMHOA4kib9q0agkggqKk-I6RrvsJVTUZz_rlVPGUQdGEnQxck9wRzea6uor62SZuCi8MMXyx-bEq0uehBja4-cZfDK3SSSFZ2r4cXOuc0qO1DSgHHkrEcxyp4kYt7EyWIz6fSH726mpf8qtAy-p5GI350-h-Mh6Q
Date: Mon, 28 Dec 2026 12:01:18 -0500
X-Gm-Features: Aa3M54oe8qgH_QFG-qnuYCZW0cVbV9sMqPoDFEK9C1G4dEnRIeOaxJ3D3jeA40w
Message-ID: <nh-49f80845-0499-4069-b168-ab3cb02a718d@google.com>
Subject: [PATCH 6.12.y] serial: 8250_omap: set priv->line before enabling IRQ
To: stable@vger.kernel.org
Cc: jirislaby@kernel.org, gregkh@linuxfoundation.org, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for
interrupt handlers")
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Assisted-by: LLM
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/3b3a642f7df2285f49a7bbbe5d1c23fa442c7d94.1791873876.git.jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ jiawen: Assign priv->line before 6.12 startup accesses PM or enables IRQ. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.12.123 QEMU fixture observed priv->line set
before a test IRQ was enabled. It did not reproduce concurrent open on
real OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c
b/drivers/tty/serial/8250/8250_omap.c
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
