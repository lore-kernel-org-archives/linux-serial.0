Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708351;
	b=3mMUIkVQwlUCh0hL82tTt+6IgPCcDG723UZfOPTMZwtqSNdfMlB9lWhd3zbCadAxyKME
	 oYrPNBFY8MZahJlaaaIy1fqJI2qRo6mn+AOfdyMrPBF1w8UOmHm96J3R+qU1Rzg+uFbIb
	 SH27XZYYNiDAa5s8MwoL6Wi6YSXO2xhX5W2DUnQ/ofKdKFSG8XSFXpq4uJ/XsNhT++TBR
	 oTEdenRjJNxda9qIRflwsU74NOPm8jcowdWh3HH8eBaqce7LPtOQH2HuZGJklLD+NPFl2
	 hFfukDeAIAZ/SP+8FgeiycSFL3ETcNODd+lZm3hh1dEU7oTC3c/lwtLV+EcPiGF0f1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
	b=Fuu4bvlmy3JOXTrQ9ZhVVnVKwmnrPu810SBQfJ3rypa7+9U9cHx3lEBofPO3tstP12UT
	 UodGj3lEw50YgKymK8gSjkBJcxATQkoCPoDFjCM/jXon7MlE9fZ6RiP+LGiWvljAL3XCQ
	 zO9lW1JB61KachdRpXfkt3Trt4Ra2hS03hr8xTiVJz5fvZXlcQ1JMSJbituhTN4L4YLQs
	 F+8kP/E/2EM8nsqYUMEE6I/+sH3UUJGB6CuHZrXZPNtncJsdbWjnILkOr3JWFzVry4k7S
	 FOmanB0oheUhPJXo9DAUsrTnnYS7qHRrL/hToRpC8cAhthw1xD+dwIATRTQ8e+tyxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LMnxPMUO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A15C606A333
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 19:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A15C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LMnxPMUO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29743115e9.1
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 11:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708349; x=1798313149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=LMnxPMUOOy3ENC/aE8EDIGc0WA1o0cdeDnTL0EkBOT18E0npA2fHFFNnC2iu5hzNzQ
         NSjtU0c15m3LJAoQVFQMkeMiZ8i+SmDtGlQinQwy67VWwiVQKDPsgfk4lsljwI2FOYRo
         ern6m/Ig9X2rz5gSkJz1gyOHc5ARcsb+U0nCUvU6RfmGoq09398rHcetGRg6xzH4K4Lg
         X2sKvdaOC8a3BSRoSuEsxUhCheSh6Gq4eHjv9Ps0AZGL6QasrLRnGKSM6KpZ/5crVNHx
         HiQjwobkMPkvlqve7HqQiFFNrF/gYmegj5sjkIUsEQe69nhfXLAyKgVPLV1A8dO2j17t
         G1aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708349; x=1798313149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=Ex/61Y/MzewKNHZN0M2GH0kLEfMmuOW6p60EW3GzRPUeHAlpWr6NuR+owWfjlNCgjZ
         W3BWBJNwg++2A8c0X23Xx+D+CgbGKYJUSW+WpdfN+dqMoysaW+IYAiQJFDS+FlbR+GfU
         4EJRAVG099UjR8JMwEWf0YT18zGoI7uEWvFOQV7novojB7CPjm3nT9t5NcKwwpSK9SGf
         fwgn4D7M63OQElLmevXU20g4xD3DLiI0DIoWeZHY3teI6I3NbT/bMFOWH9rIlR9VF1pH
         bhs8+w8QXkk9H10vUxqKOi4S1g0A16mcH7bqrw+4BcTlhLDx0YThZsaR5fCCDfk1fZVi
         ITeg==
X-Gm-Message-State: AB4q+uElUvPYZToF1XFTdlhXZBxZjwhMNQdBQCJxWIz/OaWJR+CxmTOI
	yojHECH5/UcrDvT8McGoK1ETp9/fQ3OB2HwkqfBpY7EAdoQUeoh2z92Yqub8vrrsIpU=
X-Gm-Gg: AZFdTZcG9YAiOJWGp6M8/SNfmyjvNfLk01rbpRenKA91IYTIfyakEUC7klHo5i0B+0R
	TcVjWMpzYwiQD7Z4RwlGiX1of+gsQRwT/PERp5u/EuCFB39js3zMmOJeOIEpSzUykE3wB1Nt42i
	X0pIB4qZKuTwn4vxLRHOWhYI1gFtfWSss3ns/ZZuVHqDWITXY3me5mGZuHyzFDoDaLwpEpRAjCG
	I/4v23sfz6ox7aJ4cOHr7zbQTcVBjiPDVGsjKleTRIqKPwB7zRFY3Es7sGTFQ4Tbs9NB0Ks0iu6
	TxmpZDV1rNAN4TneKfJlPtIlP3QZD3loXhbH6NUjAgnr3V13nt10GwlRlylfJLLd6Q/gPjrHL5e
	SJu/xaVMgJeMeMTZvw9rXnFZj7rQPaAHcxkYO/i76MY/CXgRadfBWv7IXF8G4NIxT9xsr//yBT0
	NkaMYcRrxkA8i2E0zM7wmNFVOFccRnFvTtANfq2uL/7wBVQUVJrNpGgUtjYYozb+PPnYcGoXNc9
	k8fhm+HLGP3yFU4ZNKgfvHP1BQj5eSac2TNf2sZdcvo9T8HAtCuQSXa77D/Na7eP3huMABkNYGZ
	fxihEBqNhJN6VHT3lpiWtaui1mvGD2W749Ihyljz0nzHkIlhFqI0wDZj2VrZ13GbAjXS/PCdtrt
	eT+PN/2itZxULXrQFzpBq+ed5ywEjvfYTcLqhjyw81JAQtWz7
X-Received: by 2002:a05:600c:3485:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bdb2545b2fmr42014415e9.9.1797708349337;
        Sat, 19 Dec 2026 11:25:49 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.25.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:25:49 -0800 (PST)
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
Subject: [RFC PATCH v3 2/2] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 20:24:33 +0100
Message-ID: <20261219192433.98708-3-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219192433.98708-1-varadi@v-m.hu>
References: <20261219192433.98708-1-varadi@v-m.hu>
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

The XScale-type UART (PXA, MMP, SpacemiT K1, all registered as
PORT_XSCALE) supports hardware RTS/CTS flow control through MCR[5]
(UART_MCR_AFE). The legacy PXA serial driver sets UART_MCR_AFE whenever
CRTSCTS is requested (serial_pxa_set_termios() in
drivers/tty/serial/pxa.c), but uart_config[PORT_XSCALE] in the 8250 core
lacks UART_CAP_AFE, so serial8250_set_afe() never sets it. With CRTSCTS
the hardware then never deasserts RTS when the 32-byte RX FIFO fills
up, the port relies on software throttling only, and interrupt latency
longer than the time needed to fill the remaining FIFO space (16 bytes
above the RX trigger level, ~1.4 ms at 115200 baud) results in RX
overruns.

On an Orange Pi RV2 (SpacemiT K1), UART2 is connected to a Broadcom
BCM4345 Bluetooth controller (hci_uart, 115200 baud, CRTSCTS). There
this showed up as an RX overrun (non-zero "oe" counter in
/proc/tty/driver/) during controller setup, followed by
"hci0: command 0x0c14 tx timeout" and a failed setup, which leaves
hci0 unusable for that boot. In a series of 36 boots, 10 failed this way,
each with an overrun. With UART_CAP_AFE added, MCR reads back with AFE
set and 36 of 36 boots completed setup with zero overruns. The kernel
configuration and the device tree blob were identical in both series;
apart from this change the two kernels differed only in an out-of-tree
watchdog driver (a panic notifier), which does not touch the UART.

Setting the "auto-flow-control" DT property instead is not equivalent:
8250_of then passes UART_CAP_AFE in up->capabilities, and
serial8250_set_defaults() only falls back to uart_config[type].flags
when the capabilities are zero, so the port would lose UART_CAP_FIFO,
UART_CAP_UUE and UART_CAP_RTOIE. This follows from reading the code; it
was not tested.

UART_CAP_AFE only takes effect through serial8250_set_afe(), that is
when CRTSCTS is set and, with the previous patch, neither RTS nor CTS is
a GPIO. Ports without hardware flow control (e.g. consoles) and ports
that use GPIOs for RTS/CTS are therefore not affected.

autoconfig_16550a() builds up->capabilities for a detected XScale port,
and autoconfig() warns ("detected caps ... should be ...") when the
result differs from uart_config[], e.g. after TIOCSERCONFIG. Set
UART_CAP_AFE there as well, as is already done for PORT_16750 and
PORT_U6_16550A.

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On tty-next the change was
only build-tested (riscv defconfig, W=1, no new warnings). The
autoconfig_16550a() part was only build-tested: on the K1, 8250_of
fixes the port type, so autoconfig() only runs on TIOCSERCONFIG, which
I did not try. Not tested on PXA, MMP or CE4100 hardware.

The problem was investigated, and this patch and changelog were
prepared, with the help of an AI coding assistant (Claude, Anthropic):
it analysed the boot logs and the 8250 code and ran the boot series on
the submitter's board; the submitter reviewed the result.

Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index b12aac3d1fed..c8b49216bcc4 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -149,7 +149,8 @@ static const struct serial8250_config uart_config[] = {
 		.fifo_size	= 32,
 		.tx_loadsz	= 32,
 		.fcr		= UART_FCR_ENABLE_FIFO | UART_FCR_R_TRIG_10,
-		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE,
+		.flags		= UART_CAP_FIFO | UART_CAP_UUE | UART_CAP_RTOIE |
+				  UART_CAP_AFE,
 	},
 	[PORT_OCTEON] = {
 		.name		= "OCTEON",
@@ -1050,7 +1051,8 @@ static void autoconfig_16550a(struct uart_8250_port *up)
 			 * We'll leave the UART_IER_UUE bit set to 1 (enabled).
 			 */
 			up->port.type = PORT_XSCALE;
-			up->capabilities |= UART_CAP_UUE | UART_CAP_RTOIE;
+			up->capabilities |= UART_CAP_UUE | UART_CAP_RTOIE |
+					    UART_CAP_AFE;
 			return;
 		}
 	}
-- 
2.47.3

