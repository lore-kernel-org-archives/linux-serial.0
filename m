Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.16.19.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802037;
	b=m9bzr3igQ125J0crzw50HoP6xhjkjueT//udykVqcSkslImCDReHVn1w4mO4dv4OGB1p
	 z33eHt6HTasTpMkfSVGFxDwcZKDW1fCWClEjpmztDETuAnAEfS4CfhYEpTSIgcAo+bU+j
	 CxC7po/cjuwMFFmfXM3QHEm16KBqSB5wA+2lzKSgJP7SZJ1OufSZj9Gspjbierru+Ziy1
	 7Y4vSEQ3fQ52/QNz7n4P+rGpg7SNtl82wxOxIUhGMqJJeVEC8MomAb7xA7zZr9JndYAe4
	 TW8Od1Le8ROKBIM1jJRzdWnbj1cNq2fNobSZzgcEH2BTnZRZJ9ODDl9bXgfPxujbqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802037;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:MIME-Version:Content-Transfer-Encoding:Date:
	 Message-ID:X-Last-TLS-Session-Version;
	bh=/lW58NE5YRUd9Rd4seHuVPc3uoRVk/aH4ZWllPGxot0=;
	b=uzfS/0d1gSF+kbeLSjxFM+lmMuC6PET6KRHEu5UBTW5/GBMy+2aedoWru0aO7P89/tVJ
	 Gr9aBnefbAf6367NjFwd4ENqHbm/8x2Ucwl/Re0BUm5F6NWEDjBTSVeFTbzg7k9qzyua3
	 V+A00AUyHpJq5vLpPVLN+pgTkPM164GYQTwpID3wsSOvry0Pt2hAp0engz/aSOugloyiD
	 0uWPP9gjc70VydqWntVmnTvWFY6z1Y8uImRGL0heqDHkcA8/xoTOXXudLkk6sd6/I8wEd
	 tD/v9KtEoD7lHi0BzO/LdxqsdIukpnbOuEuRL6qHxEWZDRef26x1MnJRMYdMt25l6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uray.io;
	spf=pass smtp.mailfrom=uray.io;
	dkim=pass header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b=mPLCalgP;
	arc=none smtp.remote-ip=81.16.19.15
Received: from mail.uray.io (mail.uray.io [81.16.19.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B66606A31A;
	Sun, 20 Dec 2026 21:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uray.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uray.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b=mPLCalgP
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE289A330F;
	Sun, 20 Dec 2026 22:27:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uray.io; s=dkim;
	t=1797802029; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/lW58NE5YRUd9Rd4seHuVPc3uoRVk/aH4ZWllPGxot0=;
	b=mPLCalgP2CasHOzMNoMGiNPY4mcYuwiIqlBTIwz4iOY/8HQ9vV7gbZ9MYalnAINxGOuZmy
	Yj6w1e+84xNVgReVb3u85bw2XBK5FKklX8olRpVMpGp5RzIJND9m7ByDvvGDEObHl8CHFE
	H+sI30b4lrfBZ7YutFtqhzfcgl1EqyxepzEeGF6EH87q+uw7JycB34LrkeRRDbCOKyie6X
	IrHoQc1lRK4Cu8WBq3DHqT6qM+rsmNqjtiJuORypTiCX5hKxo/YbPAbdFDuCUs30NMrzOW
	gcH9GwGIqVxI2jsGAiCsTXxeMFurxzVMYUCT5zqmP2pqgGoRFWJ71VOeWz4usA==
From: Michael Uray <code@uray.io>
To: Nicolas Thibert <nithibert@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, Heiko Schocher <hs@denx.de>,
 stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
In-Reply-To: <20261208152059.1280771-1-nithibert@gmail.com>
References: <20261208152059.1280771-1-nithibert@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
Date: Sun, 20 Dec 2026 21:27:04 +0000
Message-ID: <20261220212704.5dc4517e43a9@uray.io>
X-Last-TLS-Session-Version: TLSv1.3

Hi Nicolas,

I tested a backport of v4 to Linux 6.12.112 on a GL.iNet GL-X300B
running OpenWrt 25.12.6. The QCA9531 has an ns16550a UART without
a fifo-size property. GPIO1 drives DE via active-high rts-gpios.
RS485 was enabled at boot with both RTS delays set to zero.

I alternated two read-only requests at 57600 8N1 with a single peer.
I checked the response header, length and CRC, and sampled the RTS
GPIO via debugfs immediately after tcdrain() and again at the end
of each transaction.

Without the fix all 300 requests timed out. GPIO1 was high after
tcdrain() and still high at the 180 ms deadline. I forced a TX stop
after each timeout and checked that GPIO1 was low before retrying.

With v4 and the UART reserved for RS485, all 300 replies were valid.
GPIO1 was low at both samples in every transaction. rx_trig_bytes
still reported 8. These samples do not measure the release edge.

With v4 and a local null console I saw 298/300 and 299/300 valid
replies using the same 180 ms deadline. DE was low in all samples.
A passive receiver counted the expected number of bytes each time.
One write plus tcdrain took 256 ms. I cannot account for the other
two missed deadlines. A separate run with a 2 s limit passed 300/300.

I also tested a local probe-time variant setting UART_CAP_FIFO and
UART_CAP_NOTEMT for PORT_16550A. It passed 300/300 on this board.
As the review bot suggested, setting the capability before publishing
the port would avoid changing it on a live port. The FIFO defaults
matter here because there is no fifo-size property. I did not test
concurrent TIOCSRS485 calls or other UART types.

Tested-by: Michael Uray <code@uray.io>

An LLM assisted with the backport, test automation, analysis and
drafting this reply. The measurements were taken on hardware.

Thanks,
Michael
