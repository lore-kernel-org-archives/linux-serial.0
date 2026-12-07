Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659170;
	b=OvTNYUqZsE3clF5SikW5eQ1H7xMUHjvllmkAflka6IoucpRIZY8T3HGlPGD8+H4fnSSS
	 z/tbSIjD0jXoFMW56/FlvPQyGw42IiMEndsRFvCD0LQFsFnviNzkSHW/86ZfWEWfEAjD+
	 J3qt+G2MIDq9PJiKF8hYSPa9MPcKdhs70fOxHKAdCDL25p+igRlJgPY1JTZ+Sec4Ceq1I
	 RJH4e8BtWGV0/mhrRIWrb7YBp/6lUtzR0uhOd/pLtJtXvgblAyX7du/yRtNYSLRweoeMw
	 Vlch3/3/si/kGM8ToeVR3/zZ1WfMVK6vykKLBbTccJQotMaYWZJSjJNnCATjRNJjLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
	b=kn0Jobp7XLkYucI2oxNd/okUixlPS9gX9I5pbarMNWJobqRuggGzTgUOkFL+EksQoGsy
	 9fpbYV/sSu9x4WC9jBNHpWmlERtrQ9PTWOTu7h14ytAby8MKjaekQ4fZxWlkmuq8n1Kx7
	 z+9xZ/pmagDa/PoTa8sOpt73C7tSShym+ZI0Bef/cCnNmR4zqUs0jcmf5aJfILX3inSQ8
	 TmGZHibVTOpYtfql1rCLr521SbiF/Y7y3VWC9VEEpOGSTokcBOq5I0RVzJcOyh1UI8Fx3
	 Dk3iWfo1MUGz7UZgkRex2D/3D67UEGt5AhkreKByLxLEkTadMjO5yxg0/NBwwxdHLXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92425606A321
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92425606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+eJmF6l
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so25136385e9.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 07:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659168; x=1797263968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=i+eJmF6lmt8pu1y2Aqs+lYzCxsCXFeqSuHClqMQbO4YN7qxvzLQ6d/oFkIYxVQ2LMn
         /sZbOFkqeNq0tQzoUVVETT8y697cjf/Q3vCIYEZdvWTYjZ6dRcWUngDTeNODSOPVbMDI
         PQWGCbvoFYj9F6rGzFp2E3s856JxbcL6GShyeEWdxI403hXSbCBXo5GTFgzgIu0+OR8Q
         Y3IHJQLm22/8AwiNn058IvoSZy0tUnjTjlys6FQb9FFK78wY159NiOPxyXE6GrEmGGcP
         NrtFtjQF6DrMx+b3ziKIl2Z8vXWJ5WjPXUKB5cND8mH3ds85tvx3lObxJPojIxU4eH+B
         EpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659168; x=1797263968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t784VcgdA+mVShxcDdXrA4C+Kf1wuiA2I9153MrTPAk=;
        b=JxQ/TSFc/27gkUHiR62EEe5tbWTzy3r71wMTsosFzoTu9W2Pgxw4hqi6TA6nywbAjt
         r+boLFr43TzzPalHYEVI4dtfCFtg2FqnX4rmfqBYMcAiA3GkHaFaMJDNkk+1aeSRWjka
         i0u1V1NiZKzOYn3ghQRV5IJX31DDvazjoLGiQ3p+VhexY7t30K34fUpuxm4UDxBkBx+Q
         2RSImdO1bWcHy/MR7GGV0ZuLyFA7aIEisTxqeQvhjpyBUZ1aYjHKvrheimZnjKxQ3UX9
         H8yzUlqRoe8627fAcduSz2ymjH//o/vmoK7PHoyFDgWwt19E2j1nQd7qPuvdpFh03OI+
         bdag==
X-Gm-Message-State: APuU4Z9hM5TZENbdBsm/EV3Wn/uwf9cXnZbUjD7gBoz7vwXE3t7k5/cO
	PZPIchyO+5Ji8WSapmoijicve/3Frx2niGzgECpPuucZyYd2L+7m8OX+
X-Gm-Gg: AZFdTZcnB9Hf/XjQmE1gG5lvcPl6s+iGqaW/37g5ezD6ZfQQgvvp058zD7Au0b8+lpq
	/IxJ6DsOFGu6Je2RYrf6+2TtgWR7tlEWfWLlLGOlPXT7QR4x7EkN09G5je18+ZKJKrYl1E6Kubv
	Ff+sYmU2PiQNZkBgbn+9ClO69RByXYyJP6vrnSRPiWxzSSVT5HyCezrXd1cjP6itMm3Dlj8QW8u
	F1xPmg4ZmYhlt5MtrVYG13vK9WnyGUeh87ouaYFAToJ73hx8Zwkd/D0uKoZctSNKh6RjJp2foyR
	thCOIBD9dLgPb9afmbShfjegvLzMh/szip4LxuDkzIqTqqZxNsBNVVHZMSs0sRrop6/thGpEY3C
	xNlIMSdGT5RYbxmPY+UQz5dYMQFClW68yvpm651dMJWkpF8J18KPpb5ffTv6psdLVNctXxcZGR5
	WpfC/VD+WwL4pEj4KqxraI052BW5aBYuUR6B9wt/FIqYb9X8QcIQvMCjYdR1IQ6jS6CTJGuhvzL
	yQ0fXKVOOo3d3hTk4wIW/Yrs5ixF+7CcKJSxyppZz6g1Nft2pfNPxu79mJWQkMzxB01FiI/p34x
	UckvSkxnypNw8V8iWhEGQeXxNswb3/BJUt91hgN1ZhoQSmmT2FMpGme+YG4fhnmi5Wwuf0xW2bV
	fgE2Tg3H4TKvWdQLKpm6eJIlvLGz1EOAncbRyxFfi8FAJPCLloAjJB5NsLnR8ZbPHkMznt0G0VO
	ivJA==
X-Received: by 2002:a05:600c:3f0c:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bbeb8ecc6bmr221765755e9.27.1796659167871;
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm391112145e9.12.2026.12.07.07.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:59:27 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: [PATCH v3] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Mon,  7 Dec 2026 16:59:24 +0100
Message-Id: <20261207155924.1192573-1-nithibert@gmail.com>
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
in 8250_of.

Set it after serial8250_register_8250_port(): serial8250_set_defaults()
applies the default capabilities of the port type only when
capabilities is 0, so setting it before would drop UART_CAP_FIFO on
ports without a fifo-size property.

UART_CAP_NOTEMT is only used by the em485 stop path, so ports without
RS485 are not affected.

Tested on a QCA9531 board (ns16550a UART, no fifo-size property) with a
CA-IS2092A RS485 transceiver whose DE/RE pins are driven by a GPIO
(rts-gpios, linux,rs485-enabled-at-boot-time). Without this patch the
GPIO stays high after the first transmission and no answer is received.
With it, the GPIO goes low after each transmission, the answers are
received, and rx_trig_bytes still shows the FIFO trigger level.

The problem was analysed and this patch written with the help of an AI
coding assistant (Claude, Anthropic); the tests were run on hardware.

Fixes: 0c11b88883db ("tty: 8250_of: Use software emulated RS485 direction control")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Thibert <nithibert@gmail.com>
---
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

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

 drivers/tty/serial/8250/8250_of.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index b41ca604083f..bc7c19f92db8 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -298,6 +298,9 @@ static int of_platform_serial_probe(struct platform_device *ofdev)
 		goto err_dispose;
 	}
 
+	/* Set after registration, so that the port type defaults are kept */
+	info->uport->capabilities |= UART_CAP_NOTEMT;
+
 	info->type = port_type;
 	platform_set_drvdata(ofdev, info);
 
-- 
2.34.1

