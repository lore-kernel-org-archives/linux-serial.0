Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743271;
	b=t/lvdDFacfEx5iRFXagRyjchN8VitI9TyBDkbEuZyh3PM4zpEE4DhFvnOFbbr+4kMR93
	 c5vB/tdeGyrHGpKLIgnPs1JgeH8b1usgb0eNOuoTFx1j/0vNsCE1Ga63yKpc07BJQbxvO
	 bGKHBnd/P6zv+aI6iE8vlFLm7OusxfVDh+oLmpH7W1oUX0k/l9HcU1FWYrW+GNaxjaqkz
	 Hc0t+5Vx/ChpYJAd8Bx5pV2HqrDmaWMG5jrk0zrtsLW5tsmcp4r71Ox1+GrrpNcWnoxOh
	 Jx6tpI7GaIgW2/bwVhThpyJdKZB9QR4UkhtWj5mMf1M//7nCWIQfah5CxD0bNvDDINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
	b=BOSP48D8ebr+IpSjb45PwUpK06dpOCzaLPgY9dvX9OvorjaNQy/yY8gASwMD3Yr9X+DB
	 plzAkMZOK47TWBx377SvGsmN6FuRjinaqeCjDMwUHdB6a/DoATH7Zxsa8KUUsmlN9FJEX
	 zCIuUCEkXDXEN9VKtDqyZVPi+BASgN8XYoufLuyKI7877C7DoRnY1jlr6h0iG8117hMig
	 oll4UAbvJJLjMyCWZnufGj2Sdu+sknTXBmhM89kBSJii82K0mHgJchg//Vng3LiO25FYm
	 YkknlR8apH3uFy1eVOCQ46honA3uJ8Iwrxo1rCswl3MRVBbkTEIR3T/bkDBPDohM/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USKS+iwn;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC873606A336
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 15:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC873606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USKS+iwn
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so4874645e9.3
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743269; x=1797348069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
        b=USKS+iwnYczf782LLUEOi9q7T5HfgFIw6V8rcjQ9CJ2T3bVfRjjxUrMPFdEFHhqKUI
         K0UfqkVZ0NJZPo0Y49lZnaew7W8hiE2o7b/5en+JoH6rvoWuSoL55JtbF3Si1RaTPLCd
         7edE2d8auZW3NGHPANyvremYUUaT8b6gjYWvIvAuhJKaIaFcf9e6ZrnpNBddc0bospwd
         K+78ekVxoNfbYZ/KeryUmMoqeHTvj6t8oQjcM4MsFf2swCcPFPYA2PCYeWA/iZJ7Mau8
         zM7Hw0brJ+UYNhVLMo1vEwlEpnJOyPhMNMRDv+5niqBY2FN5Yn7ipU+xopJrjRjxH686
         M8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743269; x=1797348069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/KkURVY3cns48Ppn7EkuAoCw8FbHoG6E1BTA91BPTo=;
        b=TOlkEyBmrz0Kusctl+i3V15OkA02pZKx9Co6B/Ei0q7POL6r7NsDvBiYWGVNPOOz4Z
         3CjBmwBzP1klGOXfcO1W9PbrWrq8uGYNWYtqObgy/FtmHuvj1jhvaF354Spyi2Ef+JLK
         bQh9KzBpyVlLPnHEwbK5QDhm0a8iFT3XTglfNyApaK5xBfoU9DWXpkQTWKNYqVWE7c5V
         8fH6O+TQab9NnuD29HpOK/53c3jfsUZd2EaLYlYneu/9XGlwyxy8w9ICrF/30i4ktT/6
         GPSVhynYYW0v9CfsC6U2XcREZLp2APij/DdEevXwGBdHtfKDkjgWcxMdrUD5i2SmGjA0
         x1sw==
X-Gm-Message-State: APuU4Z+0QZ80X4YwTVrge+IfEUPPOvOuP45ssGOBOpSEwTh6apQCRP3o
	rLRw5yXF99UohBGm18XrC/P6r0D02T5L6d0n45v57rVX8BIv98pgYgKm
X-Gm-Gg: AZFdTZfFAR4xvbpp8RY0nkgzHvusUqe4AK+BIXbhL2fTprkB6cnkfjJBY8rmcmJ9ZGP
	AgiBYbwSuc4bK1oKodTlJVCPbkUmXb0ux+wad5k9gH2RsMC5FgxsxbTweMqlBA9kAmUso5EP/Vk
	8BnKNX9J9iY5qzBFX84MlCXnrvo1i50Mt0fsMlOU4lODic+EsOEfTYSpcpyX8dvb1IGxycZl502
	aSZM4YhKB3P1pPqcVUCGp/WDzPDGLTW2/PhlDuhbFejuIHiqq4445Tw1B7DOaEgzx75yMO1K7a4
	pNiIri0S/f6QyrLMePCudYxIqA7gJIj2ehg4mK9yoOQEQe7XqXwdHzuacnpS9QZ7RjEcDLgHTiE
	vWnKFf3/n2fR1ynccNLxUyBwG3oe7ookV8lboHFwx2HkF/Uk8suceTKqR8wqRL+pE58ls6vRWCo
	1dk0+3Yuwdv7LYw+B9fz1RhhyJkxeiDbxpomIqF+7Sf73Ewkt3gAH3LR61Jxn6VwZia+DFPWLEy
	eqAZLYgnRf4LN51Fjafx7H2trEB1wDdwiHZ05BwNIZP58Zu5ZWaAzjKD6G5tvnHAX0fyTyT14Jr
	uUv7y/Bmc4dPrmSCzLgmigjYMkx7E1tKN6x5FmuljB3grFeYLfjw7FzxpnKprof8i3HdphnhAYL
	cbSPww5MtqtABm7cqXDZ+0R03pTw0jTnkFLXXbJWete4jPZeEAB2/dWzkhQiQBoSz1OdhWGlY4F
	tiMG8=
X-Received: by 2002:a05:600c:4595:b0:4bb:c483:ec99 with SMTP id 5b1f17b1804b1-4bbeb6ec489mr273866945e9.4.1796743268690;
        Tue, 08 Dec 2026 07:21:08 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm78381735e9.8.2026.12.08.07.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:08 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue,  8 Dec 2026 16:20:59 +0100
Message-Id: <20261208152059.1280771-1-nithibert@gmail.com>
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
Content-Transfer-Encoding: 8bit

Since commit 0c11b88883db ("tty: 8250_of: Use software emulated RS485
direction control"), 8250_of uses the software RS485 emulation (em485).
At the end of a transmission, em485 releases the direction line only
once the transmitter is empty (TEMT). A 16550 has no interrupt on TEMT,
so when the last THRE interrupt comes before the shift register is
empty, __stop_tx() returns and nothing releases the direction line
later: it stays asserted and the board cannot receive the answer from
the other RS485 node.

8250_dw solves the same problem by setting UART_CAP_NOTEMT, which makes
__stop_tx() release the line one frame time later instead. Do the same
in 8250_of, from its rs485_config callback: it runs with the port lock
held, each time RS485 is enabled, including from uart_configure_port()
before the port is published when RS485 is enabled at boot. The
capabilities of the port type are already set at that point, so
UART_CAP_FIFO is kept.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time) and a Modbus RTU meter.
Without this patch the GPIO stays high after the first transmission and
no answer is received. With it, the GPIO goes low after each
transmission, the answers are received, and rx_trig_bytes still shows
the FIFO trigger level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
v3: https://lore.kernel.org/r/20261207155924.1192573-1-nithibert@gmail.com
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

v4:
- Set UART_CAP_NOTEMT from the rs485_config callback, with the port
  lock held and before the port is published, instead of after
  serial8250_register_8250_port(), which raced with the live port
  (reported by the Sashiko review).
- TIOCSERCONFIG still resets the capabilities, as it already does for
  UART_CAP_FIFO and UART_CAP_AFE set from the device tree; enabling
  RS485 again with TIOCSRS485 restores UART_CAP_NOTEMT.

v3:
- Set UART_CAP_NOTEMT after serial8250_register_8250_port(), so that
  UART_CAP_FIFO from the port type defaults is kept on ports without a
  fifo-size property (reported by the Sashiko review).
- Set it for all ports, not only with rts-gpios: em485 also drives the
  native RTS signal (reported by the Sashiko review).

v2:
- Rewrite the commit message.
- Drop the code comment.
- Put Signed-off-by last.

 drivers/tty/serial/8250/8250_of.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..cd559a420581 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -116,6 +116,20 @@ static int lpc32xx_handle_irq(struct uart_port *port)
 	return 1;
 }
 
+/*
+ * A 16550 has no interrupt on TEMT: tell em485 to release the RS485
+ * direction one frame time after THRE instead of waiting for TEMT.
+ * Called with the port lock held, also before the port is published.
+ */
+static int of_platform_serial_rs485_config(struct uart_port *port,
+					   struct ktermios *termios,
+					   struct serial_rs485 *rs485)
+{
+	up_to_u8250p(port)->capabilities |= UART_CAP_NOTEMT;
+
+	return serial8250_em485_config(port, termios, rs485);
+}
+
 /*
  * Fill a struct uart_port for a given device node
  */
@@ -207,7 +221,7 @@ static int of_platform_serial_setup(struct platform_device *ofdev,
 		goto err_pmruntime;
 
 	port->type = type;
-	port->rs485_config = serial8250_em485_config;
+	port->rs485_config = of_platform_serial_rs485_config;
 	port->rs485_supported = serial8250_em485_supported;
 	up->rs485_start_tx = serial8250_em485_start_tx;
 	up->rs485_stop_tx = serial8250_em485_stop_tx;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.34.1

