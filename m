Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242406;
	b=JNVTTskMJC2nYhOy8pOMND5n7uxWgPftKXGB0+8IMVVldSZuYPjnkK9gTQPH+qxzA05+
	 LGOqP64rClhjFW6f71eA3q2WMFBGTlP2Mr17lemKvRy7DBQM6QokTjso7BkCNeSkGJoYj
	 y96U3f5bSO4LEiQ0Rnq9PM6+FvI7/zfmPwsAtLiZ8RwEgj+PcQOD+85hl5R5scs3NTbei
	 iiNzgvNkOMXqUHSvNcZNm9gmFHJMcmZpzwm9AjFGLz0JB0IEKuqHasel38kGIhsLwxX1z
	 8CsPY9BQ9zuvIebDq3R+hZFp+LV0Wn6BBbHKicsUlxlnmVOfHIUlaUZDfjH0vRek4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
	b=NSSm97j8emOUE9J6S9JidgKlK8UMTyOurpr35iPqCuqM+2G8W8zF0HvODMtZXsKMt59c
	 25OJ1p8kFyqGVjh3OFpbYAuumbYGjD5nIvkKZW6nO8C3RYn6r1O+YXmNYrlsUg3ssT5S9
	 0CetlZGxC2n4UV1QTWGb7o9TBJYhty8aGDPpCKVGRAfrFlaOo7SuIaDSY8W4BSej6m6P/
	 jx/mqgnAPM3P+8MU2Tl73t9Jn4jzNAcWja9CnEH2DJqXh/imhZxkIBtm0DYw5RvP6zYzs
	 60PgPSOwm80gvjSica8u64FNPF05eDUaCG70SET5pH0mVJ/iihN7N5UP2u2R2lTh2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gwDCWtLW;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DAD606A339
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 10:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DAD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gwDCWtLW
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso22312245e9.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 02:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242405; x=1797847205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=gwDCWtLWL9U0gJLzRHIH8fepSd344f/8kXJZinNlT5XBu61lQDQE1OiMJAQQl9/6sA
         4KLSvhAMyObVZ7Xt868ZDo6hs2Yve1haTSfcM7e8jP7IXwb44A57TeI9+pcZQAMIXhjW
         EobmgByGTWFcGT1iId3aFStz/8MYGVXe5y8RlsvFwH54wJvtwz3VUl1wlPDl9msznZxx
         W0ItNP0I78oZlefuuJlXw5C5J4+PTzCslzLXzIkndt3keJgIvgdGhwZ1zAR7x28QL2y6
         kDiBumIeShm3vYg5lPu80IvpzytLin9Pcp6e5Ni07IOdWRLqZHD3jnEeB8WLaBCFeted
         2agQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242405; x=1797847205;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j20KbQTGhAY6BSAJ1gCbtPD40WcWO1nOzpGm9+p4U40=;
        b=I1QPrTCeGnWxQT/OqbNiJC2NPkGRd3M92b2RToC9pBvGeMPOtTGerEpsKjHm/rB7np
         WgS0P10SOjJH2aTAiLyvz7WTPhwJoFuQ1VYpSWHM0mPLhvmc/s5MIj6fM4UWDLmm/SsO
         36hFVY6NA+ubLdeQvwnWV34BuGydQ4cfaMepTynfw7CWbK8iqWXRZ/W0gJgV40mPhM8o
         1VrUjjF381OF6YyDWZ5Nfu3whlz/FH0Sxe6syGfwqannglzVWny3wrujio5kNTrqJY+h
         zikavc4Y+4e7E8lFfyYI9IUeNIdGPnN4BO9VDKJZSwpil4LHNOafc5xTIVDOuWeAeWlI
         qpWQ==
X-Gm-Message-State: APuU4Z8W5o5KJzjmhxyRchDCUJ0+vGziEWOsl/GnBxkF49pPYjxA+61V
	KTn+P5f/CKBAukq1FJLqFZ8R3bIEMHEX2HEkNLKfUYF6Ju5Vxhbv7OlWFKjPVH2hCB8NqCkt5Eh
	VPG6RqzfiFA==
X-Gm-Gg: AZFdTZeLugnJzyTvZ6dxpWLIWa6a7k/cLAt/8mCqXxmxz0E3V6kOZQXI0KuRWLarWBi
	cgXcZ7uucRmzocvenTE1Op7CQ55E3hyIQMtWegMDUoCzUMlLeEk/NEd8TSNbRJXSKDLqCb+601D
	c7AdYmTHSAFmD3P/0VIC0L5n/iCOmpLRDoJ1PCDjwrlA1CofBO9dpvH3Y8TitNpVN3mR/TAAuDd
	Db/z2HqCYl5OHmVCuTHpGz2rAUM2L+YWYNcO8ihDah1qaPrACYCUOTqC2qttLma4fRYS1OiJ9bj
	7rmZiRq+lq4cgoYsKyiA4TQPKk9R8aPEMhkJATqzBKaRo3R6lUSMZ3IinBA/Y6geRVFfYwhaOOh
	zwm9rJ391pV0LK6V2/+ru23DZU6Sepbc/6zLPWKCsBgIGusGD1VrFbXSXUp0glGw4KFFq1sdojb
	tHf8G+pni2njL3xjhBVUmhY7FcdFCK064AaARJEH7VEFFyKL9tMkDLwhHzyTdbT3i7pEaq4d21s
	GzlnksMW0P3chYuMieQ4sNzAhE03PeGbBoSAYmkOx0KBDchDU7kz8aTEPz1Q9O13B4HmZhElVaN
	4dzH6UweNWhGf+Gx/HF8N/sYhTsK9fh6bFpSQJr8spFvKZI4Pp4lSIGCpeJgRixsDrEBQHchUVs
	g7h2fXCCtbOYV+stRH8xOkJrA09A=
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr115581035e9.15.1797242404361;
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm81671615e9.4.2026.12.14.02.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 02:00:04 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH] serial: 8250: enable auto flow control for XScale UARTs
Date: Mon, 14 Dec 2026 10:59:59 +0100
Message-ID: <20261214095959.40902-1-varadi@v-m.hu>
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

Testing: the series above ran on Linux 7.3.5 with Armbian's SpacemiT
patches and an out-of-tree Bluetooth device tree node (mainline
k1-orangepi-rv2.dts has no Bluetooth node). On this tree the change was
only build-tested (riscv defconfig, W=1, no new warnings). Not tested
on PXA, MMP or CE4100 hardware.

The problem was investigated, and this patch and changelog were
prepared, with the help of an AI coding assistant (Claude, Anthropic):
it analysed the boot logs and the 8250 code and ran the boot series on
the submitter's board; the submitter reviewed the result.

Signed-off-by: Imre Váradi <varadi@v-m.hu>
---
No Fixes: tag: I could not identify a single commit that introduced this;
the XScale entry has never had UART_CAP_AFE.

 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237..293832c6a 100644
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
-- 
2.47.3

