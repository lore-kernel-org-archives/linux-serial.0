Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902645;
	b=EQvkU1TWOUdnzh3ID0vKWwSfxjSlvLy3VHai7enojGMIUeelOheM330vwdqT9yFTYYBi
	 H0kGF4Ao/AosWnjzxOcf55hKRyyYTOUu/MQbeqm+AzawsiBGwr+FDAPHyuaQkIX66yELi
	 knANPN8KkWcgT/A5ag0hi9xcaDBHLdcN923lZcWfRK/6zF9u7uP0+n8DMUD+lZ5wnix5x
	 uGaAzEqhfVRRTXiDtPveoxjRP+akwx9E+Fv8zxAa0kIxS3RF9f+6RuBektDFE9Grk6T2a
	 Gr2IVsGjD3Ln3X1YHmH4I4HqIQw+jc9Xhq+ZzaGmjbIZoo4oOxroqmwX6YEeOoKD8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902645;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jRyyAj0yJjYieOysHhMZzAXDN/2nT6YBIIg1rZCJh24=;
	b=KRd7HMfu9d8RsWS08mkW9Jz46fttHweHzU9DYSOusBb9EFeYUxo1FhKrl0d7qFEUWniU
	 M8gYb0xP7OnajIMv67PMJ0tVFYvgpQ6I8wFT5fvGKDYGpWnxjE5+EyzQqQjBxnPKDsXq9
	 iRy3FbfHuO1on+LMk+xMyNOYeZ32hPlvgf+gDOM3ar/qz2l3y+Ipnb/fmeUJoaZRscuuo
	 hXIjZMkKD8lem8MP30UNNWefBMsEFEGbpQB+Ex0uzBU7dVewyX0tgDUjWdtYF2pBRBoap
	 pUBX6sJuKu0Kk8ovfj+aYWXMJvMcFN7LWlKcBRRkzY0RKvk46gR9XqeYkX1YirgW1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="n+/10ulW";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB498606A31A;
	Thu, 10 Dec 2026 11:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB498606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n+/10ulW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jR
	yyAj0yJjYieOysHhMZzAXDN/2nT6YBIIg1rZCJh24=; b=n+/10ulWYG6LeNrI7Z
	NMynnvwbZNjPJOqdzByOGlDt4AnfPwYbWlrL8GQr1oPN23TUeuvT+92wEfE6iZF3
	TbXoVxItu+98bi9XOrUBDO/fldNIWFjD6hxwNLkqal0MqJCujBIyf3MChUyjqo8t
	bh+ozF0rZNkrtpngfztIWSvuY=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3HxvPjhpr1b_+Ng--.3941S2;
	Thu, 10 Dec 2026 19:36:51 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rui Wang <wr574332525@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Thu, 10 Dec 2026 19:36:46 +0800
Message-ID: <20261210113646.418-1-wr574332525@163.com>
X-Mailer: git-send-email 2.53.0.windows.2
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
X-CM-TRANSID:_____wD3HxvPjhpr1b_+Ng--.3941S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4xGw47XF47ZFW7CFyxGrg_yoW8Kw45pF
	Z8CryFyr1qqF4ayw4a9a47WFy5XayxJr42gFy7Gw1FywsIvrn0grWfKayjg3WDur93uFy3
	ZF1avrykCFWjyFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEQJ5UUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC9hQ60msajtRrGgAA3Q

Rounding can produce a fractional divisor of 2^dlf_size, which does not
fit DLF. For example, a 14740000 Hz clock at 921600 baud with a 6-bit
DLF produces quot = 0 and frac = 64. Only the low six bits of 64 are
stored, so DLF becomes zero. With DLL/DLH also zero, the baud generator
is disabled and serial communication stops.

Carry into the integer part and saturate at the largest representable
divisor to avoid overflowing the 16-bit DLL/DLH latch.

Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Wang <wr574332525@163.com>
---
Changes in v3:
- Shorten the commit message and use a 6-bit DLF example.
- Explain the carry and saturation checks in code comments.
- Drop the redundant serial_reg.h include.
- Separate integer and fractional calculations with a blank line.

Changes in v2:
- Saturate divisors above UART_DIV_MAX after carrying.
- Base on tty-linus and check applicability to tty-next.
- Extend arithmetic checks to the 16-bit divisor limit and beyond.

v2: https://lore.kernel.org/r/20261209121737.1855-1-wr574332525@163.com
v1: https://lore.kernel.org/r/20261209113600.446-1-wr574332525@163.com

The divisor calculation is unchanged from v2, which passed 35166
arithmetic checks.
No full kernel build or hardware testing has been performed.

 drivers/tty/serial/8250/8250_dwlib.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..b612eba1e85a 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -31,7 +31,26 @@
 
 	quot = p->uartclk / base_baud;
 	rem = p->uartclk % base_baud;
+
+	/*
+	 * Rounding can produce 2^dlf_size, e.g. 64 for a 6-bit DLF.
+	 * Only the low dlf_size bits are stored, so this would become zero.
+	 * Carry the extra bit into the integer divisor instead.
+	 */
 	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
+	if (*frac == BIT(d->dlf_size)) {
+		*frac = 0;
+		quot++;
+	}
+
+	/*
+	 * DLL/DLH hold 16 bits, so a divisor of 0x10000 would become zero.
+	 * Clamp both parts to the largest supported divisor.
+	 */
+	if (quot > UART_DIV_MAX) {
+		quot = UART_DIV_MAX;
+		*frac = BIT(d->dlf_size) - 1;
+	}
 
 	return quot;
 }

base-commit: 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc

