Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720937;
	b=KRA7ZTGiEOin5CxnT7Y+cWYbFohoBp6sZHwqLHAyW37S9FicoJhG1ya3+553JCq+/BLb
	 4yWwJ4YKv5iv/v6l2GC1lLQre+rIkQxl0B8YkAKVShIqYVeROhmvdBDINLhF6hdFMTthB
	 WAl8O72mPPqvQCD3MhbxO3XhUsDjc8oTQpSZXOz/PHg+7AaNtrQSF77rCErJv3Af41CLb
	 iRAoXM3jjOF9Wk2hfV8Mu+3mLZBLUDlRf2UEuclrMY4F2JdtXG8XzD7PlsNOzVR23Hs1j
	 mCfbQ3od+diQVy8jGnYMfkFvjrReKLfvcjMgHGh0XJqE2gpmqg+4lWGBjGB+WqzMzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
	b=dnRhIqa6KvTIRrjr0NYxu5eDR6llX3eZbrcE2QJhyyBzaAG8SopmZfLFbmKUp9Ei4WuV
	 /VrP2tuEns4ESjfCw6r2p5wcdFuZ18yNXn5ykOv4e6APLNJJnVBNrPafwCAuTiSOAx3TS
	 /CouAkMSEUAfuEhoEaobKjVu4USnEWKap5AMZLV+FvGXnyW3dD6y3bTpKCQUQgJIZpZSo
	 jsj537vPMQJyTs1rCejQwRi24ylH77JZ+OIAxEZBzgORnRPpMZDfAWZBCVM3vGxcctTNA
	 GgTys4VdKqBmFb8/yP2D3zcBN5TXVaxlIf7NC1IN/Q4d4OUqXrOtznn61BQ/ExqxDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Ah4pGFt9;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ADF606A33B
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 22:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8ADF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=Ah4pGFt9
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so2015203f8f.3
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 14:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720935; x=1798325735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=Ah4pGFt9O5qHNBH/NsU5+BiHgnXf/xnOve3ZjnD25EeOdj7TCysB8+0SZazaLW0r0A
         RU7Y5425AN0PyBfM6fOkQz5UquMb8L5XvcR0m44/FWiXf2KR5q153o28wEMv0FGTx6cj
         OAhQqhAcuSaPWZxuhOu1tqUFJzBci6cc+fLBEaRshacoQ19iShzNY/h7AABSWgjkzbhM
         bVfqdihSzvFfAc7N0oNxT6mk36H8m7oe6f1fEOK6ydYpPPLPzbd8iEi3qmokPj3y2cdD
         SSAOLnjRPxWKvxq6dbTkBAMZjy9NyQtbkw7hcfogVJ9yyMlBP0BUXGZWhA6ugYblEsGa
         /blw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720935; x=1798325735;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxVGT5DQ/7xUiseABwl/msOEc1D7bm1ooYBEnyjPBGY=;
        b=jbNZEc8kgrb7qCtM1s+8nxYcZQWaBNXvi4rfgWk6q3Wwv2UN9gBmgAvcPg+U+w2Ez4
         AXt3QOrCOKru5/2RIYe+VFiABpag+K22Tl6AXb1yO0ZR8mvtRX5jd821cZ1+5I7BQib3
         vDUzgtfECLPQbpwa/qHTppzMC7YP3/gVt4goeuq5FZApGZpewSAVh98EUKRGRpK3JrPO
         bwNLRen6CRjBGI9aV46wKY3t70JPuEWi0q2AC4n/wf5D+5T6hqqr/6jOPD9WsFs/uSLN
         dzEDs8CjIrsLGH6KPtubks3TMinJKYaT7b5aD6ExbHciI1vJa6D5BMNIvOdgxXID3RDU
         JElg==
X-Gm-Message-State: AB4q+uGKHj5TTReVQodnnI3K6JXmdqrWpcaSy1LgTMJR2DDM3KdIH30+
	umm5l+MH/d31O8lQtdaS3utjn/O6skM0YZq01fTxUjBH9zI4UIyoM83xP6t79XYUpUE=
X-Gm-Gg: AZFdTZc3GlcwNE6lRr+HGkK/1Jtbw/h8iMAy8Rp92n2bXKIS6hJRtyONC4K6TfP6UIa
	3XYW0FflCiL9j8XTSFo+Dk6jLgvzO8oUi9MywmPF6JldX+zFWpilgxqO1epclzmMUQPU/Y+3m0v
	BF7K5tp3js+SC5EfGV5GeGVpcU9b72mIcQ6wdR/V4prKZG6qXDgTWUxIS+1zRMqM43xK3MwQpFz
	+uUY9BVIwmFWUv1zknMFVyDdhWWJBlkS+OttlV1NPcVtIET/ytskc0AcIPVsQjrQrBYhJULqH2d
	UJhGhM73Lsc02K55b8Ei9T1qU4fhlbCo0SmSkSZsrlvlsooRIIG0bxQfxF2MGDRaAmLGX3VmDpu
	u3kp9AWqPdjhMleXgcG10fn2P2lO6oOjJuvofoV0LUEMGQIya5Duu9upGj56S+MHG7lb3Q2Id4B
	MQ90+D7SnoX/xCUnJs/BYhAOBuJxRlORw0/cpTpEuzf69W1U2P9ShOrtEEpeD8+777P/4yDU2kn
	Mb8SbdnmaPUj1B6r3W40X9m55YxluCCcxs8A7uH+Wz89S4V2QuNjI4/wFykw4atISVcFJ4tZxtI
	taoaE9LwWTQRAPccP26MRFfO3L6oN0z43N/1jiTzA5mM9e2hdSs1k/oxBNtLTd2KNzhzU26ohcF
	CPWnfCWaczNY0gddyslrcu8zH74uaSeb/j3JCkggTbOLy4+D1
X-Received: by 2002:a05:600c:c16a:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdb6f77d0bmr27121715e9.26.1797720935146;
        Sat, 19 Dec 2026 14:55:35 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:34 -0800 (PST)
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
Subject: [RFC PATCH v4 3/3] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 23:55:22 +0100
Message-ID: <20261219225522.14866-4-varadi@v-m.hu>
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

