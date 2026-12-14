Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255228;
	b=C2GUSEMIUpuRPdbIedWh7HiUVHEwzUQTF30Q9Kss/ExdrPLyhF9LQnA3I/Te9+Kigfmr
	 7sAfMjKGlW/ZyzopfJUX+3Rve3CxFpsboYBkaCnNadIgK3d/rY+ROCtN/Rlbte/+6mtVz
	 Iu8gHBGQbWH36MU/eMkeklDHNeIJuBOR9/wmKWlbOJFlJAieevelGgaQ+j3CXcyK/pt3A
	 /lswjXd/BYE7yQ8UUVugmj9GnMSP5YY6lE0FlBOGhjlRlzNtzrsNWhR8PWtYY0KcOxKFN
	 jsXRVxhGZroV8s9QJP605oEF8r2BiXIM16JNbYAomaDJvR8vPIELbTyzb32pU76DyHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
	b=r87bW0YHCftwpA5AcP0NEvO6//jxH5JqF5tsPiWt8zS8HTUoRlmA1UTgb+z1rcsYk9aO
	 KuwLWDpMTUitjFb3lWco53LSrwnXSF5eF0tfguDdBrstbUBmPRXB6uBbwLYrhMRDW1sws
	 /yBd5oVc5FpQtnmnWgaqBCmOm5C3qtEesf2pdagHDpJXDX94qt++K9rJamEfw2JyRAWzN
	 l0I8DjdyCydEA++4Q8p4474YI/YnZnum0sXOrlt0gfnrPKIZ8k+jzPNfLkCsi8fS+xEEI
	 u0tpKUNAj5UZQ0ZMNYwgpqD5DzsnnfGrZyJBG+NUkIOQmNLq68kvPr9WZaDFWJSCmvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=A2iz3MKN;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ECC606A329
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 13:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ECC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=A2iz3MKN
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso2076305f8f.1
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 05:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797255226; x=1797860026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
        b=A2iz3MKNAu5hvBGl2+exypFaMtzaAXVcMPqFwa5XZ27Btuzfqzq/UdkMi/uUb5fV07
         aKM9WOOXJovkKN8GPVxg7SHVfPw/7pJg3ZVymFbg7rostyiGaJfltHTMYkCG27gsIR2f
         Z7s2B8D3ZB/L6oS1A7FC7tLvhLsmrtcaVQmv9V1hlDb6VciHUB9wvLY+mAC5Iu8IGM8C
         LZnMOECA4t5w825xSqFC3mtaP2AAhMX0p0NQdHAsmxvunIo20ewVin3yYZAbDABi8Hn7
         rabxgz/9Awd6pENVKbHx8boanoD+4aNXnEylqtt5nhbfoS7psVtnSXLl150xv22SMT8y
         eojA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255226; x=1797860026;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bm1KFkGpR4ddK/iS2ihci8VRMzlEbiebgf2Kgdi2Qrs=;
        b=gEvNNgGGKrINhIhSyE6KmK9vTOlneLilB8dL/h7YP3iSEyVA+gAsNUmhdIpmdpgOzF
         z2G0Z/rLUKMvnnQy3kX8b4u47b5y3c4PPJfFolJfkoIycNSPNX8qw+l2/3IMGLbDDIxB
         CSWldmTBJY1ztX0zv2SwW6Mo9t9A9X+HMzqam9UBh/9UEqZljD2zJrFtEZwO+FtNj1ce
         C70UtTtNJgpd0Ol5XLzWh4T/0ocufeanVmNTegt4x1p9GDErYqRbS+y6T7XotDI4Sgsw
         /Ha79EuSbJXzYdpcmwno4wwC6NG/JMYTt4V82aYCYHqAxH0PiRDxgpY47x+xVLA1n1uA
         /TUg==
X-Gm-Message-State: AB4q+uFNUCj858jJA1+7rb1f6tTdOst+t36CMNCoEU6wX7Q0PwrxFXi3
	s3ueWuCu6DseVd5xln2JPFXy7ELYB4nUVJ1LR5fEV/z7WQiL7khfO3wKY9VxmMtsacE=
X-Gm-Gg: AZFdTZdTvi331OrSHvdmDNHoYy3gkf6NS2p0UFxM3rswtsb5BrCwrjyuWw4zO0FqNBB
	v1XQU8Kjzcx+JuWafkg5j5gUuw2G1w6tuN2qxprFYGnIky+7vIH6P9dch9xKV30EdOySJw9b0dp
	gutinvolb1uTSBHPYw0Dd2UWxOXmje6ztw6JAe8ns5ofizvEqBBHfC46d+GxOzu12VqQspmGB2Y
	BlOyIqbcEwb4FZ1qCGmvgxGVm8MmYHYWjjN0iwfxRR7eu+vgEPIND/pGvmupQ7r1MvliR50sUVM
	T3/mLUGh8Wmw88wRgRfN0DMbnKTdCK3Vpdg3A+yp/LB5mGqu6ZQMUnrToY3hWfwcLlGaK7/UmoF
	/Jx2BO5eghRX47ORIdt/niKU6MnWtB0yoz/Kn6i5+8j698P83Nhcf7c1l12Neq6KySeLdfwbqkJ
	OcdKTOi9pevoKA4/0UNIN7Y+AgLWA4JGd9MzXfz8szool1MOXru+wPlVzHVrT/eYNsewvhI9Xsb
	iNx8RIiKM5UkU76WA7dd1B7qnOUJwaCMh7CP8GO8VDi91eIOozxHtjtLNy8ryGFfcpaMUVTvO46
	UqzKw7LzURDXxUX5s/mQwzVq42ptG7zlQDVsAw+S6D4Hgil0aAg8/u/QMJKEec3vcvHlztHIZ5X
	5e1It0MhcgqfwsH7KMhEPvUHS8SOBy71cFXFK2SGr/8ulx5f0
X-Received: by 2002:a05:6000:26cf:b0:4e5:f447:426d with SMTP id ffacd0b85a97d-4e5f447426fmr8285586f8f.8.1797255226201;
        Mon, 14 Dec 2026 05:33:46 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm10031419f8f.26.2026.12.14.05.33.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:33:45 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v2] serial: 8250: enable auto flow control for XScale UARTs
Date: Mon, 14 Dec 2026 14:33:42 +0100
Message-ID: <20261214133342.69714-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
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
when CRTSCTS is set, so ports without hardware flow control (e.g.
consoles) are not affected.

autoconfig_16550a() builds up->capabilities for a detected XScale port,
and autoconfig() warns ("detected caps ... should be ...") when the
result differs from uart_config[], e.g. after TIOCSERCONFIG. Set
UART_CAP_AFE there as well, as is already done for PORT_16750 and
PORT_U6_16550A.

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On this tree the change was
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
Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a(), so
  that autoconfig() (e.g. via TIOCSERCONFIG) does not warn about a
  capability mismatch (reported by the Sashiko AI review of v1).
- No other changes; applies unchanged to current tty-next.

v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

No Fixes: tag: I could not identify a single commit that introduced this;
the XScale entry has never had UART_CAP_AFE.

 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..d9d843083593 100644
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

base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
-- 
2.47.3

