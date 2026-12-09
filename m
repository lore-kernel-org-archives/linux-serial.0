Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818706;
	b=sewu1Uj4E1TabgjsL9WvxuPX3uacuhSi1OoX7kriXknTEiVH3qlRI7dOLT0ayasIznjy
	 xL7Mv7JIh77x/J54H1hEBbNwRrKQUfSnpBOhIn1kcgTZe1CVfPOSAhVmYPUSqeSnkf7y5
	 FK+ijc1sPrFzI53dTo3YmANLVt9VZfqZL6oH+OCU5LTb2nrdjKvxirT+TaUbYlQMA2WoF
	 DyEh868FykbEfeAxDnAMbPc67O3k8nbMv4B6psi1wPu8Tl77CoIItAcDNhB9spDgPpsd+
	 endTuVLplUC4PmcUs2h6qP3rPucRPR1Pi+PWUf6NRnhq9pOQ3QZrnVV1k1NwfqaoeMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818706;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zseHXR8hel3lPXeBLRxhyv0vcfYeP8dUUYj0CRN79oY=;
	b=GFe6n4qY0ZZBghd+bR/5X6n86ttx/UJk/rbs14s3jkQyL1e1v0H/KaNGYpwYXB7kz+XW
	 lxJ07hm8k51NhxOUI07vOihA84ODdye857DqmG+JZndg7czJzPXcBM8jicHvM4aoviXxU
	 kTPEJiyzeckSg5IOktOJpTJUDnry+UJ+pIYtIP3jFwWcnunONubx85PQkU195tIk+UkwG
	 ae84zveO5GVKfGe2Zm8srbN+qiQqurMiada01qxQD/bjZds9FCbta4wDdPlutcptsp3QN
	 6ArqaylpnIfDF3Zmc0Ce4C5n+1WGr4o6xGHFArQp19ESMT1GQ3U6GtRQQ6gD2newsUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oU5d0ySU;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66128606A31D;
	Wed,  9 Dec 2026 12:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66128606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oU5d0ySU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zs
	eHXR8hel3lPXeBLRxhyv0vcfYeP8dUUYj0CRN79oY=; b=oU5d0ySU+AhnXO7rJE
	XOR/c3tpwR98vmqh2SGLmiu85OMZF0BNce3uVGlQhOKMq2F2PHbnev8vSvc4QdWR
	cRKkvPsp0lIeXCSHraQYwFpYF7pga9JtUyMmWk5E6rNSR/ijdSRF+BbspXooRW2I
	QsKbQk78hiGEHj5Bfpxg63epo=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgC3cZTkRhlrJXRrKw--.65306S2;
	Wed, 09 Dec 2026 20:17:46 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rui Wang <wr574332525@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Wed,  9 Dec 2026 20:17:37 +0800
Message-ID: <20261209121737.1855-1-wr574332525@163.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261209113600.446-1-wr574332525@163.com>
References: <20261209113600.446-1-wr574332525@163.com>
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
X-CM-TRANSID:PygvCgC3cZTkRhlrJXRrKw--.65306S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr48XF45tFWxJrWDXw4xJFb_yoW5CrWfpF
	Z0kr4qyr10qF43Cw12vay3tayrJw4xJr42gr12kryY9anxtF1ayrW8Ka4jkwn8Crs8uF15
	XF13u398CFyUZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEGYLDUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC1A3thmsZRu2QBwAA38

The rounded fractional divisor can equal BIT(d->dlf_size), which is
one greater than the largest value supported by the DLF register. The
driver writes this value directly to DLF without carrying into the
integer divisor. Since the extra bit is outside the implemented field,
the fractional part becomes zero while the integer part stays too low.

For example, with a 29.4 MHz UART clock, 921600 baud and a 6-bit DLF,
dw8250_get_divisor() returns an integer divisor of 1 and a fractional
divisor of 64. The effective divisor programmed into the hardware is 1
instead of 2, resulting in 1837500 baud rather than 918750 baud. With a
14.6304 MHz clock at the same requested baud rate, both divisor fields
become zero instead of programming an integer divisor of 1.

Carry into the integer divisor and clear the fractional part when the
rounded fraction reaches BIT(d->dlf_size).

The resulting integer divisor must also fit the 16-bit DLL/DLH latch.
For a 52428795 Hz clock, 50 baud and a 6-bit DLF, the integer divisor is
already 0xffff and the fraction rounds to 64. Carrying unconditionally
would produce 0x10000, which is truncated to zero when programmed into
DLL/DLH. Saturate an out-of-range divisor to UART_DIV_MAX and the largest
representable fractional value instead. This also covers integer divisors
that already exceed the latch width before rounding.

Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Wang <wr574332525@163.com>
---
Changes in v2:
- Saturate divisors above UART_DIV_MAX after carrying, addressing the
  16-bit overflow reported by the Sashiko review.
- Include serial_reg.h for UART_DIV_MAX.
- Base on tty-linus and verify that the same patch applies to tty-next.
- Extend arithmetic checks to the maximum divisor and beyond, including
  the 52428795 Hz / 50 baud case.

v1: https://lore.kernel.org/r/20261209113600.446-1-wr574332525@163.com

Arithmetic checks cover DLF widths of 4, 5 and 6 bits, the fractional
rounding boundary, and saturation at the 16-bit divisor limit. No full
kernel build or hardware testing has been performed.

 drivers/tty/serial/8250/8250_dwlib.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..1d76921ee43f 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -10,6 +10,7 @@
 #include <linux/property.h>
 #include <linux/serial_8250.h>
 #include <linux/serial_core.h>
+#include <linux/serial_reg.h>
 
 #include "8250_dwlib.h"
 
@@ -32,6 +33,16 @@
 	quot = p->uartclk / base_baud;
 	rem = p->uartclk % base_baud;
 	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
+
+	if (*frac == BIT(d->dlf_size)) {
+		*frac = 0;
+		quot++;
+	}
+
+	if (quot > UART_DIV_MAX) {
+		quot = UART_DIV_MAX;
+		*frac = BIT(d->dlf_size) - 1;
+	}
 
 	return quot;
 }

base-commit: 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc

