Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959761;
	b=DYsz+AAcGMf6g4ymdNV6BmGaoAB7atga4LmjL/Eew61AkNkqN1lTMU6b+Xwf5OJZ4q3S
	 p2Rnb42VL+yVUb1LPiALwwijyVcQvMC+wCuNQy/r0GajWcO5kpo7u96zmUb160z1dak2z
	 wWF+UVIfr+d6KV/fU0IPf4SR9+pXAgx2qzNKoUk3Qh/ancQYoFSlLxDk2aaSJonDxUzv4
	 GQMbF6dz6EQzKcJJab1NUaQQdcpJaXUlc06eQk9dKKUtSef0XsaH67zjHb1Ofdcs4zg5j
	 /k0+CAiuGErSVZ/ZFJsiqzlpQ++0fi8T4RSCtcP+m3a8VCaHsAGhLF/QsnvJd0V/9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959761;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eAcwqZHxwNnd+zRkVxinCNzpuLXROXYdwbrw4iepR/c=;
	b=zrcKVZqWhxdQFRmLV0Uh7hJjopkzdtNPNmCs9KzhMOtxvdZkrhA0G8Vyw6QRVVktShZg
	 WGdt9gAZ7qZIeESoUxOwVEN16jzLVM7simbUeGJHCknyNhBXyhhH4npQbVsPGVOX+0u3h
	 IM+UUKabmO+5fRj5ZGdQrmt1x5DgWNr33ESbLXxMG8us1dZesXyzoLH2hNU1z1HvuwzU1
	 D6vER7FvHj1MeAmt3otQPFj4gJQTR07E6uOByTeZgb/m1qX6P+qI9WGa8O9U6UJdVBTr5
	 znxjpiAST9KX1YFSq1UNPTZizOXCijPUNADgeRdeXQKshxYCTHJ5OxFfEfx0X+dUUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cG5GsY1N;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2606F606A31A;
	Fri, 11 Dec 2026 03:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2606F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cG5GsY1N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=eA
	cwqZHxwNnd+zRkVxinCNzpuLXROXYdwbrw4iepR/c=; b=cG5GsY1N76JtMhsMFJ
	xVquhVvuegQQlS7aDfigcZ/asQ683jFffHB2nw6G595TNOvsvrtRmdugx/J7c0i5
	kWDKulFUXvmC4d97FqgedPTYIhtNlRBNqkwnnwPWcIAdVaxvLusg2QCR+vr5Co1r
	GYWesXCY3LfhgERCALNbddVU4=
Received: from LUOBO-DINQG8T.hobot.cc (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wA3FBDvbRtrglGaNw--.16458S2;
	Fri, 11 Dec 2026 11:28:50 +0800 (CST)
From: Rui Wang <wr574332525@163.com>
To: andriy.shevchenko@linux.intel.com
Cc: ilpo.jarvinen@linux.intel.com,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	wr574332525@163.com
Subject: Re: [PATCH v3] serial: 8250_dw: Handle fractional divisor rounding carry
Date: Fri, 11 Dec 2026 11:28:46 +0800
Message-ID: <20261211032846.631-1-wr574332525@163.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <axrIr1ESIQmVjWMW@ashevche-desk.local>
References: <20261210113646.418-1-wr574332525@163.com> <axrIr1ESIQmVjWMW@ashevche-desk.local>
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
X-CM-TRANSID:_____wA3FBDvbRtrglGaNw--.16458S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW5uFy5uF48WF18ury8Zrb_yoW8CFWUpr
	Z8Kr1qkrWkKF4Ik34vyw1kuFZ5CrsxJa9rur15ArWUua15GF4SvF4IkFWY93s8uFnYy3WF
	qr4Ut34DAa1jva7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU0dgXUUUUU=
X-CM-SenderInfo: lzuvlkittskjqv6rljoofrz/xtbC9RM50WsbbfPxOgAA3r

Hi Andy,

Thanks for the review.

> No, just explain the condition what will lead to this

I have rewritten the commit message in the prepared v4 to explain when
rounding a fractional divisor close to one loses the carry, without the
specific clock and baud-rate example.

> This should embed the below check, no? Or do you expect that quot
> can overflow even before this increment?

Yes. With uartclk = 115500000 Hz, a request for 110 baud passes the
minimum-baud check, but the divisor calculation gives:

    quot = 115500000 / (16 * 110) = 65625 (0x10059)

This exceeds UART_DIV_MAX (65535). Only the low 16 bits are written to
DLL/DLH, so the programmed divisor becomes 0x0059 (89), producing an
incorrect baud rate. Keeping the check separate handles both this
pre-existing case and overflow from the carry.

> Does it stand for all variants of DW 8250 IP?

The Synopsys UART product page explicitly lists a 16-bit integer divider:

https://www.synopsys.com/designware-ip/soc-infrastructure-ip/amba/uart.html

The DW_apb_uart 4.05a databook also confirms this:
section 5.1.3, Table 5-7 (page 140) defines DLL as the lower eight bits
of a 16-bit divisor; section 5.1.5, Table 5-9 (page 144) defines DLH as
the upper eight bits. In both registers, bits 31:8 are reserved.

I also checked the in-tree users of dw8250_setup_port(), namely the DW
platform/ACPI and Intel LPSS drivers. Neither overrides dl_write, and
the default writer masks both register values to eight bits:

    serial_out(up, UART_DLL, value & 0xff);
    serial_out(up, UART_DLM, value >> 8 & 0xff);

Thus the divisor write path used here is limited to 16 bits. I have not
found a wider-divisor write path among these users. The updated comment
refers to UART_DIV_MAX and explains why the clamp is separate, rather
than making a blanket statement about every DW IP variant.

I will send v4 separately.

Best regards,
Rui Wang

