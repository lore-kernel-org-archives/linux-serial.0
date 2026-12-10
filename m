Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902628;
	b=puY6yKSfff4aICPkZz/odOCrM3zovCeQej0I1IozSXz96cFPS5A3rasj6Ibc4bnoOeAj
	 dZ2fuEySffAPwAWydOT9avtlgvNLuUDZLhHbKYbGm+boAtCzprXhNVWvxYaxv2g8mpdTX
	 Ev5xfp4Fqpu4sq9BxfVzL7h8QZ9PeXhNbN7ao5VZKspe/TWqo9LX4R4FtqUjxWVRPk8Wu
	 4RnJkCTFHEN5QJxshsNsGT9DGapA9e+O4XmZH/FJOoQX6yicB5P0G7OJumJ/ifpY94M9y
	 6BGHDWgsseKOEyIMpbykipLlrSNkqNx7wrC7GFdjwTk2m3ugywlmdDGyGmv0TbpgEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902628;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=gg931jb6xAO0+b30/RjZFPUlefBhrGRqrsOUkZ2yVVE=;
	b=Mojhu/RSAHcnXmAKRRbn365d1rLMm8Bw/+oxaMAqKTPqs7LQYc5qfYs2IowB0+T+KS3t
	 HVd4FpzxQKshC1Ktv3pToSr7nhbhhLEUEHSY/2gJHpmdsyAalNVy+TvUidNID2J6kNvln
	 lAqQq9nvxbSnFsdjNpV9I9o5Wf0LsCmg3n+zCGpMQ2tA+sRwPWC3oT1JH/x04BYXirk/g
	 vlflmkM6FnlqO52Oky3aXmxdqpyUz3fbbZP/Dh8m8s71Gc0j0YuNVrq/oGYNjjQrhsOvt
	 XEk68sq/oYs3X1Uz8zOa6ZUJnopV+O09hqo0JqvJ+N2jefHTretTnz5V9XWDOf+NC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UepDkxy5;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5995D606A31A;
	Thu, 10 Dec 2026 11:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5995D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UepDkxy5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gg
	931jb6xAO0+b30/RjZFPUlefBhrGRqrsOUkZ2yVVE=; b=UepDkxy5H6hWOp+Dv5
	Dw+wnws+2yZyOMgv2Mj6gKFCmz5rEAsmwLxg6n7pLzZnxuRLRj8Cn6VyGkmA5Qd3
	uDKqwSDTVBdo7mHE6/CVMM9ounj9YBeLOKBALJ9PSGrY11X8gAjHkfo11vpjdRYQ
	i2WcWJoOKLlgoRnCCix+lNR/g=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l8_AjhprwsM9Ow--.7535S2;
	Thu, 10 Dec 2026 19:36:35 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: andriy.shevchenko@linux.intel.com
Cc: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Rui Wang <wr574332525@163.com>
Subject: Re: [PATCH v2] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Thu, 10 Dec 2026 19:36:21 +0800
Message-ID: <20261210113621.403-1-wr574332525@163.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <axp0OSNx3yWxPU62@ashevche-desk.local>
References: <20261209113600.446-1-wr574332525@163.com> <20261209121737.1855-1-wr574332525@163.com> <axp0OSNx3yWxPU62@ashevche-desk.local>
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
X-CM-TRANSID:_____wD3l8_AjhprwsM9Ow--.7535S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1ruryfuryrGFy3uF1xZrb_yoW8Zr4fpr
	WDKw15CFn7t34xCF15Aw17tFyUZrZ7Ga1jqr1IvFWq9a13Xr9YvFWq9FWFvry5ZrsavayY
	qr4Yqr95AF4qkaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU0dgXUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC1AQ2zmsajsSRgwAA3B

Hi Andy,

Thanks for the review.

> Please, provide a code (in python, in shell or in C to confirm that).
> I see no such thing with this data.

Here is an example with a 6-bit DLF:

    baud = uartclk / (16 * (N + FRAC / 64))

With uartclk = 14740000 Hz and baud = 921600:

    base_baud = 16 * 921600 = 14745600
    N = 14740000 / 14745600 = 0 (integer division)
    FRAC = round(14740000 * 64 / 14745600)
         = round(63.975694444...) = 64

FRAC = 64 is 0b1000000, but DLF only stores six bits. Its effective value
becomes zero. Since N is also zero, the baud generator is disabled. The
rounded divisor should instead be N = 1, FRAC = 0.

This Python code follows the unsigned DIV_ROUND_CLOSEST calculation:

    uartclk = 14740000
    baud = 921600
    k = 6
    base_baud = 16 * baud
    quot, rem = divmod(uartclk, base_baud)
    frac = ((rem << k) + base_baud // 2) // base_baud
    print(quot, rem, frac)

Output (integer divisor, remainder, fractional divisor):

    0 14740000 64

> The maximum rem can get is base_baud - 1.

Yes. For baud = 921600 and k = 6, frac rounds to 64 when:

    14630400 <= rem <= 14745599

Since rem = uartclk % 14745600, the corresponding clock ranges are:

    14630400 + n * 14745600 <= uartclk <= 14745599 + n * 14745600

where n is a nonnegative integer and uartclk fits in its unsigned type.
In these ranges, the function returns quot = n and frac = 64. The DLF
field becomes zero without incrementing the integer divisor.

> Try to write the commit message yourself and squeeze it to the point.
> Better to move most technical details to the comment near to the conditionals.

I have shortened the commit message and added comments for the carry and
saturation checks in the prepared v3.

> Isn't it already guaranteed by the above?

Yes, serial_8250.h already includes serial_reg.h. I have removed the
extra include.

> With the added code it's better to split
> *frac assignment from the quot/rem ones.

I have moved the blank line before the fractional calculation. I will
send v3 separately.

Best regards,
Rui Wang

