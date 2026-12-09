Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816208;
	b=PRkHlmxix5wBx26U2PHxekpfLEhBzIiAPQuZufRCJKJnPTXZXfQwnariFEQu8HAdJI3B
	 KoSvTN0QyK/PGGuJolzAlYEas0+yiwa3m0KbY4ckn3VQzi8c8Ta3Cz7isJynIRWXPqlyy
	 iDUqrS2vWGzfCCAd7DKZ8JXQP8lu5PEHtG0KZZ1V3TQ22bsikXvhnf16YCHTa1SdB7AHJ
	 qxa7a1QAEJE3W6b51Hjq3JXz5z8lX2wEOZkEnlWCs3I6PCh6u+XSCKOyNOcTd6MbG0tna
	 5uB4FDVVqW5eVQgbm1ZZdcIBrLxa0uXljvvSeajhDL8dtn6Dsyoep3IU7SRPJAY8VSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/J9EmsES8xjnD1bh7qoBfa/xGDG0q3yhD1nmAVI5Eks=;
	b=gx6wjN8y7J7zGyCpslTSSLRoNCDQ/XUCTqDjoQrL551gbOx++Sxqpxhozs0nMlwXsh/x
	 10WoNUtg8OGCkiWEpWeMm6enLbTMCDMYfKdP+tT5aTRB2bQOgG0J1bxC3BXCUbMPFYZx7
	 EddztNq+qR/ktvvH0bwvMJVgqpe8revnPMEPMN7C0h4QfD5xiHjglzgk/hdTxXNG6RWDl
	 uzKzvaNrZab2LAJr9m4MBd0TZbaPOAPpW4NW8gkxNajEK5ArjFlhmVf/pcEcrOn803y8C
	 xJkU++xT46QzWZ8vGa5r/rQdodMpR2khdHArcwhb7vb+/ZqUoOpmJ6h3hUNZ57NVReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ozz9BoWn;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75086606A31D;
	Wed,  9 Dec 2026 11:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75086606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ozz9BoWn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/J
	9EmsES8xjnD1bh7qoBfa/xGDG0q3yhD1nmAVI5Eks=; b=ozz9BoWnccJYIkqBni
	eHQTP7lmgZLlm3g0+GY77MiMDyY7gKti6rvhl7lWvJD1uAIuh8Qaco0dHER0noh0
	lmwb64ejRyzzPH7HE1Q4jsEnOAt7JE73eMaF7jQZxV+JmhUsLw8PREBYftfooNCt
	0BNT3C7KPS4201Uy7NDXtcyyQ=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXqgkgPRlrgzHCKA--.49285S2;
	Wed, 09 Dec 2026 19:36:07 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rui Wang <wr574332525@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Wed,  9 Dec 2026 19:35:59 +0800
Message-ID: <20261209113600.446-1-wr574332525@163.com>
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
X-CM-TRANSID:PSgvCgAXqgkgPRlrgzHCKA--.49285S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW7Aw43CryrGr45trWfGrg_yoW8AFykpF
	s0kr1qyr10ga15C3WIv3y7tayrJa1xGFW29rnFkryFqa1avF1IyF18Ka4jvr4DCrs3AF1Y
	vF13urZ8Ca4jyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEqjgnUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC1Ah6E2sZPSjKvQAA3l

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

Fixes: 701c5e73b296 ("serial: 8250_dw: add fractional divisor support")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Wang <wr574332525@163.com>
---
Arithmetic boundary checks cover DLF widths of 4, 5 and 6 bits,
including the rounding carry boundary and integer divisors of zero and
one. No hardware testing has been performed.

 drivers/tty/serial/8250/8250_dwlib.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 9bb02a4ab11f..b7defc6d10a7 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -32,6 +32,11 @@
 	quot = p->uartclk / base_baud;
 	rem = p->uartclk % base_baud;
 	*frac = DIV_ROUND_CLOSEST(rem << d->dlf_size, base_baud);
+
+	if (*frac == BIT(d->dlf_size)) {
+		*frac = 0;
+		quot++;
+	}
 
 	return quot;
 }

