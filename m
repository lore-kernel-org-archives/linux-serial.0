Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243250;
	b=ql9U6OIO8oMshR/+ZbIrJuimNcwI//J9jKERoQbetTgSNnVmvmxV0cFKEW4RPAPoLgZQ
	 UwYdbnFHJ07Xhe0VhJXVs6oGAKbBr0vTeS2WENc57twqJmUlSbYWkb3SBaoHnKT0+hfBb
	 GDjCBm6UJEH/3eQuMIfhMfzb8AIqc+nE2vATREdSq4TlzksaPK0p92kcBwi744vkCj9v3
	 8XwcP+XTIVvUQS0hAfOOAXEiHRrkSUHfzdkBJnPtDnb8O88oNLVPYnKg9h0MXQHdUHDVG
	 VU7oToEqAb12YpKUIfVaT5Y+RFBntvrxvNKvb4ziTE9LIe6kU8cBIeIFH9T2+mT2eMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243250;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TZTy8PSQugdtkKzd4l860NInVxyPkdGzK5ZIA0c3Pes=;
	b=StFwsUwXj+Bca/TzwEanIiySUF6soJig5QC++2w/rSVUozzlcSsismH8H4ddKEbHYNPo
	 JtjDVCtl69w8Yv0WruSBBgsUITWG8NUQz/oYeXeOUbQz/T4xjhnJi3c5hdlB+1WQnR5+V
	 LyJOVDP8JEhv3Y37JxZZ/FF3eAt1Htr/oceCSjDpRIvYq6VZJXRgA/Xrw+v8WL2MRS/CN
	 5Fq3iwfi8fvVCmVKJJsxxG8RBcgENqQNJURn2bK1dCJKa7z7HTPtCIu0YiBDNisH4Dx8Z
	 SCRWwB8LJQrJFDUyN+WEPPXDaBWr44JdKbtpkxTL/dvxNob29dVeXWCave1LBfhOmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="PQLa/7bC";
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC1A606A327;
	Mon, 14 Dec 2026 10:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC1A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=PQLa/7bC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243239; bh=TZTy8PSQugdtkKzd4l860NInVxyPkdGzK5ZIA0c3Pes=;
	h=From:To:Cc:Subject:Date;
	b=PQLa/7bC96lWNYS0gIwALRYLu3ps5bAfXZ1Bvo/zEGhOCM/SyjDK/YUUnqC2cKI3I
	 mAfBgp8pkczt8apkKof2w7bj7wTrpvNR8DkM9SBTVAZgpVfuCsEDYhXicXsA76jCNm
	 mQ0k0rA0uv20+ZG7K1WjuUXsQo89sa6DwI72ZN34=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 372326E0; Mon, 14 Dec 2026 18:13:50 +0800
X-QQ-mid: xmsmtpt1797243230tjdm84zer
Message-ID: <tencent_2088095E0E0DA6C5F9F4CF1D5C37A5E24A05@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoejPdkWNtWugxKinE2n8J3w5hzW3yjuFJDqQ8II+X/TpkRKO8yGQ
	 OLg7XIWBaPltNooo8f0B1rDuyPeqY2kYkRJxaQHjP5BymXy7r8Da1s+jMxdp8bn/zP6hxylmvgrN
	 1KGNwSLmfOTgWWneNZhYYqTl96oGzTymwKL8FCd40X4MNgBLl6wp2BD3hU3hFsOmmDJ9dWX0M8dC
	 bX9QYPAENJqDv0M1lpG4NVrLmWUsUczSHWPOX7Zz66epWhrWBIDRGabkOPBRdvj5YiLfmvg4E5G2
	 LcjmDB9LH9HeHi2vq37CXWKWxd26HT3lhJw2nGiBTsH4MRG4fgWoh6FxCZhWXrA7s4p5Tzd7LM4V
	 A9Iy4z3Cqvo7PQrnSkty0D1VD4zSmNPkjmK2klW5lTtCtTeLhaFiJlFyZySv4lu0qMtRN7KZyVbR
	 I1QSK0k0vXQ8uij2sIAEtxFMOxV/1IT56+wM0Wj7oY5+KPR7UgpQ6kE63xM6RI0DWB7m8WGNDk5d
	 mqp7/KtFq9tDVH7KfJ20jsUgIIwb21UkQIu7WG9u70nwSy5WH51rcfYx6hQOHwTzJMl+ESXcaETc
	 qGs2i1ZBa7ytZAdyYnpvUPAqOIvEASAQrKjv6Uc8IxeU1F2+LYhJMXdN/zxNJTMIvoZc/TyDvRCj
	 5+5qLVM457ud4J4ghtXSIe5/HxawTTc5NmxhtANu3nmmDi4zGEJrz0cRR4m8dBZtWBThtC+5GEOM
	 Cu4jtiUqyfEgwcA6wGFB6zvXpEFEL5KNsJ7ZqVZ4fIo3KQi5leSYW4uNI8cM6WKTwumjReZ3PQ5E
	 WkQpNpShnoN6RFx8T+6JDCeEPiT0lSRLK9Rkyfbno1f18ZH22JL48u49a+1BkczX6lhYn8hcG5hk
	 ZLPThDn3fEO9YX4ilXHqgJIOumFyXECWRbBnJx7hTL9QQjTyIsUH2xvY40hNJH/9lx0eQybAUEyL
	 ERdIu6OE7A4bCBoxzN2t895KctdujUlY31IW+sl5kGeJtl+SJB6HmroEh5RbpVzYbWIhKlz/yFUJ
	 LCHgY1AWeCa9LOLIpBHM73uD4vLT3RX3G2Grk2v0fc+n/wq0oFIpHUkwR+dXw=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: amba-pl011: avoid 32-bit overflow in pl011_set_termios()
Date: Mon, 14 Dec 2026 18:13:45 +0800
X-OQ-MSGID: <20261214101345.109310-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In pl011_set_termios(), bits is returned by tty_get_frame_size() (at
least 7 for 5N1 and up to 12 for 8-bit with parity and 2 stop bits)
and NSEC_PER_SEC is 1000000000L. On 32-bit architectures where long is
32 bits, bits * NSEC_PER_SEC always overflows 32-bit arithmetic
(7 * 10^9 > UINT_MAX) before dividing by baud.

For example, with standard 8N1 (bits = 10) at 115200 baud, the product
wraps modulo 2^32 to 1410065408 and produces 12241 ns instead of
86806 ns (~7.1x too short); with bits = 9 it produces 3560 ns instead
of 78125 ns (~22x too short).

Use DIV_ROUND_UP_ULL() with a 64-bit multiplication to compute the
character transmission time without overflowing.

Fixes: 2c1fd53af21b ("serial: amba-pl011: Fix RTS handling in RS485 mode")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/tty/serial/amba-pl011.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index 7b1f99395f6c..37bce32f0de4 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -40,6 +40,7 @@
 #include <linux/pinctrl/consumer.h>
 #include <linux/sizes.h>
 #include <linux/io.h>
+#include <linux/math64.h>
 #include <linux/acpi.h>
 
 #define UART_NR			14
@@ -2327,7 +2328,8 @@ pl011_set_termios(struct uart_port *port, struct ktermios *termios,
 	 * with the given baud rate. We use this as the poll interval when we
 	 * wait for the tx queue to empty.
 	 */
-	uap->rs485_tx_drain_interval = ns_to_ktime(DIV_ROUND_UP(bits * NSEC_PER_SEC, baud));
+	uap->rs485_tx_drain_interval =
+		ns_to_ktime(DIV_ROUND_UP_ULL((u64)bits * NSEC_PER_SEC, baud));
 
 	pl011_setup_status_masks(port, termios);
 
-- 
2.43.0


