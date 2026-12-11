Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959764;
	b=Br92xPc9ib5EZzlMyqlgnIIXb50LhCDqxsstSOOlwhREqSEIGTxS0k/+u591j8DN+5co
	 lT5enE46I+3Il7+zbznsSA2yIvEwdT+on5n58WJG0Ns43rUywNZP+yEAnizX8B6G077MX
	 +G91Ah0b4rrn922lH80+SFyCLwW+RASOszxvMDNocr7NQ9k9oy9Erty4s1JE+k4i88iFk
	 RI0FdUHlwLn8I9fnHliFfD99cWFJhduupIdJQ8gCEQex9XBLYvq31hBabtdZ8f0YIRhp5
	 hTF52HwfKS8/ENsAyufL47bnPYWRcxZx2KKLz4+rL+7FCVD5SyVNs15B1aBuxGgRPPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959764;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ivk1ADTCkgAN+hvNKkQONddMyqYoj+i002dDzd5+SK4=;
	b=c3a2TK3DSl4U6dYarNv3/LKS1h93HGlWhclJ5t0YH2clI+ZlFiy5aCCWTya8Aqc4NAOZ
	 T24R4n68w+/2omxDw1Iv96ZyUAwcLecLwaaskqkKAlggXZ+xQoH8vrlwAG8tZT/FTdgzP
	 dn5Apk/HDxFy5F6EDeeBbIUhCbT04vK3aCz6dwRdjA93OcR/JLw9qYf/H/vWeFr9jNabe
	 0cEyUt/mw5iIS+pA1womCHfYhh2jpLJ9WgU8jBNhvzW4BKwwXluwDSUIWHxNRTF/hdYeD
	 onIpciyfelQe52aMtSbssBW6SKuTgoPdz0Ekw7Np5AuhMztST4gct7ozab3rLGQcLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="YHd9oS/3";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEAE606A330;
	Fri, 11 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEAE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YHd9oS/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iv
	k1ADTCkgAN+hvNKkQONddMyqYoj+i002dDzd5+SK4=; b=YHd9oS/3luTEEgMiIQ
	WLZmAE5NbzNpvpX8wOrVZ7xOrC0/ZUyWCmKt300gujhxZtzGjJv216B3JFI5OhFi
	V5JxKIakWzZNzZZ6muu8Z+0R7NWBMcJANwCJGgKs/Xw3TC/kzkN+cX6uGfig3yIg
	M28DaROFxHoZ56x6eqHwkpArg=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnr6_8bRtrTJKBNg--.64964S2;
	Fri, 11 Dec 2026 11:29:04 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	wr574332525@163.com
Subject: [PATCH v4] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Fri, 11 Dec 2026 11:28:59 +0800
Message-ID: <20261211032859.646-1-wr574332525@163.com>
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
X-CM-TRANSID:_____wDnr6_8bRtrTJKBNg--.64964S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4xWF13Ar1xXw1UAw48Crg_yoW5AF47pF
	Z8KrWFyr1qqa13Gw12k3W3XayrXa97Gr42gr17KryYywsIvF12krWfKa4jgr1DCr9IvF1j
	qF13XFZ8C3yjva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEQJ5UUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC9gI91WsbbgL4dAAA3M

When the fractional divisor is close enough to one, rounding can make
it reach one. DLF can only represent values below one, so writing the
rounded result directly loses the carry and programs a divisor smaller
than intended. If the integer part is also zero, the resulting zero
divisor disables the baud-rate generator and prevents serial communication.

Carry into the integer part and clamp out-of-range divisors to the
largest value supported by the integer and fractional registers.

Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Wang <wr574332525@163.com>
---
Changes in v4:
- Describe the rounding condition in plain English and remove the
  numerical example from the commit message.
- Explain why the integer clamp remains outside the carry branch:
  truncating the minimum baud rate can admit an integer divisor that
  already exceeds UART_DIV_MAX before any fractional carry.
- Refer to UART_DIV_MAX in the clamp comment instead of making a general
  statement about DLL/DLH widths across all IP variants.

Changes in v3:
- Shorten the commit message and explain the checks in code comments.
- Drop the redundant serial_reg.h include.
- Separate integer and fractional calculations with a blank line.

Changes in v2:
- Saturate divisors above UART_DIV_MAX after carrying.
- Base on tty-linus and check applicability to tty-next.
- Extend arithmetic checks to the integer divisor limit and beyond.

v3: https://lore.kernel.org/r/20261210113646.418-1-wr574332525@163.com
v2: https://lore.kernel.org/r/20261209121737.1855-1-wr574332525@163.com
v1: https://lore.kernel.org/r/20261209113600.446-1-wr574332525@163.com

The divisor calculation is unchanged from v3 and v2; the arithmetic
model previously passed 35166 checks. No full kernel build or hardware
testing has been performed.

 drivers/tty/serial/8250/8250_dwlib.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..3e80749db26f 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -31,7 +31,26 @@
 
 	quot = p->uartclk / base_baud;
 	rem = p->uartclk % base_baud;
+
+	/*
+	 * A fraction close to one can round up to 2^dlf_size, which DLF
+	 * cannot hold. Carry the extra bit into the integer divisor.
+	 */
 	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
+	if (*frac == BIT(d->dlf_size)) {
+		*frac = 0;
+		quot++;
+	}
+
+	/*
+	 * The integer divisor may already exceed UART_DIV_MAX before the
+	 * carry above, because the minimum baud rate is rounded down.
+	 * Clamp both parts to the largest supported divisor.
+	 */
+	if (quot > UART_DIV_MAX) {
+		quot = UART_DIV_MAX;
+		*frac = BIT(d->dlf_size) - 1;
+	}
 
 	return quot;
 }

base-commit: 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc

