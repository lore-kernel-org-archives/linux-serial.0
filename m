Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720933;
	b=dhB/JWfY0AaByp+eTsa7ZbciYJ1pJESHdS6HgkVlGw9VY+WXWt7/5seJIak2PVnbPmt6
	 iUOiXnBc7rEegQ/zNzUuvaqgHVeLEzFg7sVJe1/DHm1CyH8VtkgdF36TaS+jPCpkYxbHk
	 EfiMWXuUkSU1NZ/9NLrxYyJlGQj/dIVVl2KSvQOUbB24YPz4s73TpwuxVOTny295xwtgV
	 0ZKpYzMwFPxJEooMWm6RSOHgsEiIE0ahCV3meVLb7aFqe+DlchX3DEpsYHLzwC/yotWRd
	 u4MPrfoMbPz4Y0/auRIfUU9SO12lv0k6M3mh1bec/2KjhlHSEhUMZCELKluRroMsMOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
	b=klk4ijik68SDLTuVKbnBUpSMtKZDZxxJpTIQFThPc0wPjZUpeP2jLQlQmxpqr8gxvA8G
	 BnYpJpAqES9dfuiI+zSvuA0QTJwjc8fYRVTGbK4MPn0kg4qE0Mo4c7RBBJmnCpsrIaGVp
	 sNSRvPExypq5B6nsZEXtOjMjV9V9jQB3v6B7uXAj/VqSfSWguGHfhyuIuyUieLAUM0fYt
	 B042Fi6Nlh0H4Lpie6mBx2Ja3z2o+i53wUOE2xa8f5qOFFnakZ0CmMM3J2TiQxsbxYdYF
	 YdIzZghS+bHL+qgjQsqtF46X/sz3CobLcf9lWqYAh5fvcOe31Xe1ej630KYGNy3hHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nNE8IO0R;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF13C606A332
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 22:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF13C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=nNE8IO0R
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1984300f8f.0
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 14:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720931; x=1798325731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=nNE8IO0RCuCUjnVepxDKqWaPyM+8Te+nSFsgmwlX8IG0GibQXJGEzMMSKLdaJ0jtq9
         +BobLiBuWpA2YPxy1IOwdmlPcqp5nGWiEw+Kyj+oAcxtx1k15PUeWPoewYoyBM4Hj6kH
         6uWYWaUDWGzULMnHJIq/BT06TpXHdS+ekAYLJ4uGuby5ACHQBTzNHyLhZmxf4D7PP85n
         qvAAavWm7vKBAI1hYehuwa9bsWR76ScmG29+9Y7xSSqB9/oYs7wFU6UmlyjeBKqPkTia
         7Pe6u6b/TWfVAPcWFSyeAvRzew4UhUI9b3a00t0KJBE/jAkrsfjdN7z+Nctrfc98gFZT
         hThw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720931; x=1798325731;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ida4bhI7J2W/HBc7Jqz0KlSUmJm8bnTB7VF1nNZzeX8=;
        b=IIegkjYIuxuPBH37p6nHIwas5p3WRATU2GBH8qMS/fAQBPCcHe+TbViq+lJCZjVikp
         V+AGAGuo1iwGXDbangO6ThhX0KxGBZAe7fLXHkxtihGEHZxhCq3kk+0g257q0zOnBCRM
         y9RJ7e7T7YPYvTHGa6wxdLv3aGfYTeznhMgOGIZOjhfGSA8zrJT0Cwf3hVTaDkeRHyYJ
         g1EpU3AE1uQndjQB/NFbpAva6cHAqij/6xzpIF5aRnp443NH8yWrGR01I/aY0Z8hd68v
         UtzmNjr8TMQHavt2FI/V5qGs110VN0Cl6az+lukP1Zn6UzvFPzsSq2HtqS+P9wvNdqNR
         A8fA==
X-Gm-Message-State: AB4q+uHPHLlz4sIRVhmAFUyTamaU3LeLAl4Qx5pGlGV5uKq7anUn+Qvs
	SAr+61Kbu7YQzV0Y8jjUSEMB/LYVccyivg0/LOxH4H2oy5/vxkMVfwd+Ws6U8bvJI3s=
X-Gm-Gg: AZFdTZeLpTlUY9iRidWFRYRab9Gtg7+zrC103VdqAw81lh/lBzm9SvbgwfiJ0ifHE92
	uXWgKL20drr4jIChxi9i4zbdVCVoLWkh9YTNLz+mnguDRyiV8x+TIkRtVlJfmknJNm4DZaXMkcg
	G90KsddZFI1+bCDNqOl1aWTA1pNvTlSxikFMP7klAbDRFLe8F1DU7DC1NYmYVvgilScNqAAPFP0
	owsD1kHU12xvBIZPwTsIY3lMy1Z5Yl9nbbd7hTQcGk7SwAYiN60rVImwrQNb/i8s3H52caMvABe
	zZPPya88sXv/Sscq8xbHBYVGMl6pKfVOATROldb75u4ZlZqKzu9aEICLZ89N1s31UQURiNNhj+w
	tfEM9cKYB61cAJjf+G2xUcuAGtoatCqfOfTK3ASCIYt/VK6v/5ijZL4yHH7YIGUA3so5Ri6rezX
	n3VYpbJRckBgS4niYdvR0WdN41cot3n+gXnOpXwYfrJm/1ENcqr4Z7iOc3SdMkFJ4MiX6FFwL5l
	QQNNIkcAE8d3hVDBnrqxJHuhfFJyw6T7G5NGX0QXQjogzerJ6ka/39Rd+rsY6wYFf4gvysvHWL4
	VoMjOa08SorS0Cs4cngcLJGhv3cRaAZUOPqCMe1cWtwpUTXiaBL1IX/QUC/BML+3AtdpN2dAMWl
	VW9ycwtsOn0XoGH9gcgMC6UrfX+qc/lmQzGYH0bGpqlNwgc5h
X-Received: by 2002:a05:600c:698e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdb2569bacmr54492565e9.19.1797720930661;
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:30 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 1/3] serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
Date: Sat, 19 Dec 2026 23:55:20 +0100
Message-ID: <20261219225522.14866-2-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219225522.14866-1-varadi@v-m.hu>
References: <20261219225522.14866-1-varadi@v-m.hu>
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

dw8250_do_set_termios() sets UPSTAT_AUTOCTS whenever CRTSCTS is
requested, before serial8250_do_set_termios() decides whether
UART_MCR_AFE is set. UPSTAT_AUTOCTS tells the serial core that the
hardware handles CTS: uart_softcts_mode() then returns false and CTS
changes are not acted on in software. Commit 0a6c301a2db2 ("serial:
8250: Auto CTS control by HW if AFE enabled") added the flag because
the DesignWare UART raises no modem status interrupt on CTS changes
while auto flow control is enabled, so the software path cannot work
in that mode. The flag is only right when UART_MCR_AFE is actually set.

serial8250_set_afe() leaves UART_MCR_AFE clear when the port lacks
UART_CAP_AFE. On a DesignWare port that is the case when the CPR
register does not report AFCE_MODE, or when there is neither a CPR
register nor a cpr_value and the port is a plain 16550A. With CRTSCTS
such a port has CTS flow control neither in hardware nor in software.

Set UPSTAT_AUTOCTS after serial8250_do_set_termios(), and only when it
left UART_MCR_AFE set, as brcmstb_set_termios() already does. Update
the flag under the port lock, which struct uart_port requires for
changes to ->status. byt_set_termios() in 8250_lpss calls
dw8250_do_set_termios() and is covered as well.

The next patch makes serial8250_set_afe() leave UART_MCR_AFE clear when
RTS or CTS is a GPIO. Without this change, a DesignWare port with GPIO
modem lines would then lose CTS flow control entirely. The Sashiko AI
review of v3 of this series reported that [1].

This follows from reading the code. I have no DesignWare board with a
flow-controlled port, so it was build-tested only.

[1] https://sashiko.dev/#/patchset/20261219192433.98708-1-varadi@v-m.hu?part=1

The change was analysed and prepared with the help of an AI coding
assistant (Claude, Anthropic); the submitter reviewed the result.

Fixes: 0a6c301a2db2 ("serial: 8250: Auto CTS control by HW if AFE enabled")
Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 2afe6c52ac19..908a21428570 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -92,12 +92,23 @@ static void dw8250_set_divisor(struct uart_port *p, unsigned int baud,
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios,
 			   const struct ktermios *old)
 {
-	p->status &= ~UPSTAT_AUTOCTS;
-	if (termios->c_cflag & CRTSCTS)
-		p->status |= UPSTAT_AUTOCTS;
+	struct uart_8250_port *up = up_to_u8250p(p);
 
 	serial8250_do_set_termios(p, termios, old);
 
+	/*
+	 * With auto flow control enabled the UART does not interrupt on CTS
+	 * changes, so CTS must be left to the hardware. Without it (no
+	 * UART_CAP_AFE, or AFE left off by serial8250_set_afe()) the serial
+	 * core has to handle CTS in software.
+	 */
+	scoped_guard(uart_port_lock_irqsave, p) {
+		if (up->mcr & UART_MCR_AFE)
+			p->status |= UPSTAT_AUTOCTS;
+		else
+			p->status &= ~UPSTAT_AUTOCTS;
+	}
+
 	/* Filter addresses which have 9th bit set */
 	p->ignore_status_mask |= DW_UART_LSR_ADDR_RCVD;
 	p->read_status_mask |= DW_UART_LSR_ADDR_RCVD;
-- 
2.47.3

