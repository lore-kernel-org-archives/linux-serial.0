Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790638;
	b=tMHuf46e2QxpgfWs4Wt1mgC79zizjelRh6vmkkBAX1tANiNdW4xPZTf3zMotUYZFjMY4
	 YKM1n+eL9CxreXkPm6DFGJHxqUZR1lhWj2662G7Gqk2IGaQaswJHHrZ0JDhEfC3DHvmg2
	 d2u9CZwPu3bRTlBWId7x1yP02pj2Cu27fnxUjOOUjLt7Wt6YwPS7leFpqRPVVaRokZaGq
	 O71vZA0nmdBmoEfb0dcYC0yltxYKapCK4b01c112sa7nD9FXNIyyFZNzwHunmjnotNWWd
	 tCkbEbC9+0xdJc1Hom9cElmDJPa+KeRfN9SOT7wA7C6C2vegtercLEaarlp2t3UrKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
	b=b5MuKBRWNG9fICbT7s+4o58r7wrmkFtHFKVkN7th6qOvYBzCNAoDOEB8BFK9BTC+te/L
	 WP4dVve8G7ONu2pMF1mdzPs9cSq3zWoclCCE5cze5X8KQ9L4Wb2lWEWLIaLj98RZfkmmV
	 5kbIKezFF7Ljni2O8Sj/ykVc9Zud6t4cd/jAl9c/RJFg+e6ww9bPHEn9pCTBYn0uJj0nm
	 hq22QxV24Q7cLXwh9dM/VrPvr7eVIbk9jMvzH5DibTLKNfTj1RsjrR895574mUZnQjGce
	 RCTbec73gfJmOa0jbCO13ENZKX6DZu31RT3ktEbquynwZ5etwIiFtOLMwv7eDWLmW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhoDHRLG;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60D1606A683
	for <linux-serial@vger.kernel.org>; Fri,  1 Jan 2027 08:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhoDHRLG
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c574cc21ffso45026141fa.0
        for <linux-serial@vger.kernel.org>; Fri, 01 Jan 2027 00:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790636; x=1799395436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
        b=MhoDHRLG24/dCeUnKTvR6Bh3M15gXatT5xWD2jvqKigcsku+JHUXdcsVT5tu9loaKw
         4VKqBmB0mxQ3djGOVEggkPhh/iTuNtxCB05hxITpysisb9I+gaUIFLPBnLzSZErjKLOB
         xgkomhlmoGBme5kc5963N1kaoRvtRti0AMlj/YJUHbxlQpYB7VpDA5xVRdqmNPiSdEke
         3scNQEtsRYH6ZfqC9BZel55+Y3VASuEWTFTzIoMYT31BxZox5/0+QCoRJHAD5NyuVC8G
         eCnLXoFEB7QqLLv1ltaCbleaVql/LHPcKx/QiqEDBSgYJiFLWT1HN3c1ZAQkYPVic7MN
         IiKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790636; x=1799395436;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZMso6uqv1+eVCw1RrvPn9I08sI5oDGVoFtltqZDrNoc=;
        b=K3wcagxYyYIo6cY7YH3OKk4FiijWITjlOyl2+eTQoD/oESmBB+CoUT3xjouJv3ZoP6
         HgWoDgNogFLJ0F7Z4oxKHFMI4G0ZtO+vf7VCmdeIStTxAdotoThDrQ3Vhnmzrz5ujcd4
         Ntjuq9zPN/JXPTRDZP3TqWUufBv0oXFfXSVfVWxVMskQo+nTgStnAZSC+Y7aBKx1+1mO
         YD2xuXepPRtBVhPfGkPLwa1xDPinERoRScM6mf+bwWoUkcTEvvjTejoPWapWAWCGI2ny
         wL4ZSO7HlGgkHxWESSueSiKuMxPrt4HmzuTd4hxQe7+WOv3vX8LVvM39Y/Ze5y0yIBQg
         gGdg==
X-Forwarded-Encrypted: i=1; AL+hErHtkdOu6Vnbtem4zf+aBSp7BdhjOoDjWhSUvm3BXqcygHfTlsRyAMQNSlyDS2dGFgmK6Duqviy0voU2wwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp2JKEl+blCtxKrb8mR60OCHTh24dH0UBCL33tv6JqcEYA5iRV
	nXWQCH17Vulc12PTqxB56ie2SR5RTCVzBAMOPymDHnVzZrMJ6Zjha4SclYwWhxYnLIznjg==
X-Gm-Gg: AZFdTZc5XiJyFwA5LKY+Bkztdu7NxJOn5TnejkUh0WI3mho3vZmgyjyZi8O2r6275as
	soWvqwIywaQ2hmh2+ikiC2IlVapHm5vwid/xBUR9YT7RAjRAYIR/dh7dWlXwPgNS9QAiCLUK21L
	39HmU2UCPGX2BU3wM8ok8N8cXMmLkGjUHfmZhh7Oz7jxIi8tlUHp+LjVrD/z/DdBOwgXTbdy+6N
	eTvKD2DbnydNgUY0igkKp2yu8bEW/nKUpPL4j6LJlYtMvKDF5WUwMK3dsCtDg3msx92GK9yv8p0
	rpRQBXsrOVmknrvOGhM6toj+Nm6KDQg8dEtPl42bqgGgXVOi8OaAIq3gBVPW9QVnUvrZxd2kNsQ
	Xgpfovgwinkk63RFnVbSXgKUNCZqHq0LVObP5PiSJZv4l2CV3Z4dhgJVOUW2zAqzJfcD/8X/C/0
	pBFLZ9PgCwz6LBg70oz1g80/9YW13jpSGk14H8TabKkexKFNaY27re0UznSYZX/cwZ/RxXV+eDT
	hKkqS8Xm8qWjGF6XZM2EcbUxB8nC9hznHACXO6nWKkUqfnemrEcz4dYYFuaSx81j6cighB2LMgK
	t8QxNk3gy9MGLI+/8xu7lPc+6y/NkWpE4r+nRAfBadqXe0cXVQU=
X-Received: by 2002:a2e:be84:0:b0:3c2:94f4:39f0 with SMTP id 38308e7fff4ca-3c294f43bddmr73864921fa.1.1798790635953;
        Fri, 01 Jan 2027 00:03:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:55 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-serial@vger.kernel.org
Subject: [PATCH 6.6.y] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.634-1-liu1298662399@gmail.com>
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
[ 6.6 backport: Set priv->line before startup runtime PM and IRQ enable. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: Linux 6.6.166 x86_64 bzImage compiled with and without
the fix. A handwritten QEMU fixture showed startup enabling a test IRQ with
priv->line=-ENODEV before the fix, and priv->line matching port->line before
IRQ handler lookup after the fix. A separate fix-only kernel booted. This
controlled test does not reproduce a concurrent open on OMAP hardware.

 drivers/tty/serial/8250/8250_omap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index b4df9c377b15..5e41f8c3a94f 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -704,6 +704,9 @@ static int omap_8250_startup(struct uart_port *port)
 	struct uart_8250_dma *dma = &priv->omap8250_dma;
 	int ret;
 
+	/* ISR and runtime PM need the line; probe sets it only after registration */
+	priv->line = port->line;
+
 	pm_runtime_get_sync(port->dev);
 
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);

