Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429436;
	b=eGqv3PQgslaLtiaPmeTsQ5HodmqCnHmzCkAs61WJnZ/LwZkLdt2KQJQp26S9MsPF3EsF
	 r+O87jFGg5ctqFHDp/FFPVJRMCWeVYRJSb/3DzVbeyZAP+KI7ak8wEAZm3gCxyQk9z2+V
	 /MI67Qug6TfRX2uQs57a3rFgGJCd4zsqKRksTmZoadMwgXl13e+FmihD2T0T0tAlLLLes
	 XTWnKUdYziTT7qMIdmeHfXmNhMrkoL+VXo4akTAK96+k1A1Tt92UnIcjWlrEDsfAvLsnN
	 S1izKfyWvsNfxuDuIcTTnTcedN3uvv7aUd9+mhiHGxW6o9Z1Mv2n29Q3SfHZLo0Ka2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429436;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nnh0hkRcMEZz5AqfmVBr8f0iT+CUvfbET8IxO5HdiXg=;
	b=rFy705YmwEL9YFdXGMfElvPQZKm9sJEqUF484nvnvdSZKN6W7nwAemmhYJS3TeTCibSH
	 vRwW6RD536j34N/GQbpJh/w8907SwSRPLqqGNLtucK2dxiGP415NnxSrhOZgV/YOQL+/C
	 nSNfSaqSATfkZgor4pBxYbH1z2mVcY693kgonu4TZ6/qBjqsL25n8FOG3/4AxuERlh/85
	 TQx4S9wj9G0sIz6D9fZXKSSfjAlQ0mcEgR/mIMinQQPYcMqWy0M8kOLfxAiUQ7QasdwMV
	 jp0G+GGjFX3uCRhcK33O6o3JX0IxkgnAFxc1+r/HEApQXlIUqJZnFZe8vMsFpM0YLZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q44lIXjA;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010CA606A320
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 13:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q44lIXjA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429433; x=1797688633;
	bh=nnh0hkRcMEZz5AqfmVBr8f0iT+CUvfbET8IxO5HdiXg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Q44lIXjAlbuMWlx3ZwVPU8N+FWuPLZzS7P8nF71dv0fdv9Vlu6/3kumkJDeWQ+bHK
	 0o5UlB0ScpELpy/KQo+CUX1XTq9D468k4gcir6tahCC6Jdzo2gAsqv109Zzm5rqfs1
	 JCk2gZjdpMmI7pv07YnE6tV6jTCYTljIMkSYGbveZEqU0oNU0TFV9vJRTfBXbSplTl
	 vVcTIFIPCIi7P1b+nm7mcg/hI74dqmQOy/JY2FBh40F/qYjqLXCzbo8FkT1iw11hEN
	 ju3NIP1qjjZFQ/K4fbkzqWBLaZpCC6IIz97U0T58tr1OP8uankRkmc6oXOhEp5WdTp
	 0wQrVIPsN+YVQ==
Date: Wed, 16 Dec 2026 13:47:08 +0000
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Jiri Slaby <jirislaby@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH] serial: 8250_pxa: unprepare clock when UART properties fail
Message-ID: <vfl2Q3AtcJmufMZce4BbTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kKV_QJBbcVTunic=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 749185bfa6ad2c93a26c7f6e4428d551cbcfba92
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

serial_pxa_probe() prepares the UART clock before reading port
properties. If the IRQ provider is not ready, that read returns
-EPROBE_DEFER directly and leaves the clock prepared. A later probe
attempt can then add another prepare reference.

Use the existing clock cleanup label for this error. A KUnit test with
an unresolved IRQ domain confirms the clock stays prepared before the
change and is unprepared afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: cc6628f07e0d ("serial: 8250_pxa: Switch to use uart_read_port_proper=
ties()")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/tty/serial/8250/8250_pxa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_pxa.c b/drivers/tty/serial/8250/8=
250_pxa.c
index 0fca8ef2b3cff0e430bfb07f66dd4536acf494c0..5d1d9ef2e8ac4da30652b4145bc=
38f54024d1d34 100644
--- a/drivers/tty/serial/8250/8250_pxa.c
+++ b/drivers/tty/serial/8250/8250_pxa.c
@@ -121,7 +121,7 @@ static int serial_pxa_probe(struct platform_device *pde=
v)
=20
 =09ret =3D uart_read_port_properties(&uart.port);
 =09if (ret)
-=09=09return ret;
+=09=09goto err_clk;
=20
 =09uart.port.iotype =3D UPIO_MEM32;
 =09uart.port.regshift =3D 2;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


