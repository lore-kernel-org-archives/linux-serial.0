Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.16.19.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567781;
	b=U3G91FlErONPnfjdEAamwTnTjV6H7+a7osorY9z/IlToPmnUm3nVkRHrV7/aE/s79Gag
	 SJvA5juS/WQtbG1PRVGIvcHDrujewbpWDrbv1A1uP/w5Ybflk//7dtI60ecQcCQ7xJc3p
	 e3mRMkK7LmzifbXnls8kFdETWh8IpY1PB44g6mQOVt+5WwF/WhZFbu9/U99+kdpIQ3ND0
	 brQOB+4SLan5u4paZVyVBzOczCQwHpzeUOdStG8bdtuWFQWeKIuY9SACzKkz/ynSetJuI
	 27qAsMIP3x93gL6bXA1VFFOCIBTkXQ9t1ZmXyTHkEzmRlXp0Mj5WxuNVDrrQhtccp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567781;
	h=DMARC-Filter:Received:DKIM-Signature:Date:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:
	 X-Last-TLS-Session-Version;
	bh=K2g9sek4XkFROhSvvwFnYmS/scnOvcfq6/5F48Ue4IM=;
	b=OGQCl+wZgGZZ++tmfp7dTck1rEpUlJjMpRiImSOwV3AIchuvF8Dh3RWVM5lFPSwS7buI
	 TKIHXKBvpQM3kRlmQ5eqTepjPdZOxktY3RlRQN/zwymccq4MzUvoIGCGKVFaF8UYfQZ2h
	 A3oHjJt8viy2J0tF2djYOtpdAjX/QU/sVJ6HPhHkQend6hKijBUxz0i2aWg6pHxCPOsEp
	 RGqykPirQQiDO5JVGBADnFS7n0f938NmSUCVwcmov8wNblO9PsxwRCqUL/CtmgBH2Bm8G
	 B+WWIwu4+KoQqY72iFBDm45HxtyR0j3Y3uEEATo+H541kALM0J7otHph7P84BHuyVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uray.io;
	spf=pass smtp.mailfrom=uray.io;
	dkim=pass header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b="XhgsFy/7";
	arc=none smtp.remote-ip=81.16.19.15
Received: from mail.uray.io (mail.uray.io [81.16.19.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF5B606A683;
	Tue, 29 Dec 2026 18:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF5B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=uray.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uray.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uray.io header.i=@uray.io header.a=rsa-sha256 header.s=dkim header.b=XhgsFy/7
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1228EA21D3;
	Tue, 29 Dec 2026 19:09:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uray.io; s=dkim;
	t=1798567772; h=from:subject:date:message-id:to:cc:content-type:in-reply-to:
	 references; bh=K2g9sek4XkFROhSvvwFnYmS/scnOvcfq6/5F48Ue4IM=;
	b=XhgsFy/79BuUHiyqMvAMqxnjn4ystGhoDYNfGGqq+1WBX3wA0CVmlyYxliP+Vp7crWi+2I
	yPSXctX/9+v+odSm5Z4Zz4IquwOJi8CfgjOjVIXJuV3FEDzZIujysOmSpiACOsUdbu5Pcz
	ewwqFUN2RvRZyPqxVK0LOtbQ/Y9xGOG/qOALbB6HbnC+I8cmT4AQWUGZ0OIt42Nv5PFH1L
	8Gj5umxKB1bSw2r2ANmfx6RddtfITmx97TEbx2qzYL/edgb+BWn6jJMnLd3k1jJ+yeoYgy
	6vrjLOD8Sfgy+GtuElbBN6c3MVnqUm6SLDnO5y/3gnWupMtELDO63adPR9TPWA==
Date: Tue, 29 Dec 2026 19:09:31 +0100
Message-ID: <179856777125.3973996.965430780445936474@uray.io>
From: Michael Uray <code@uray.io>
To: Nicolas Thibert <nithibert@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org, Heiko Schocher <hs@denx.de>,
 stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT
 for the RS485 emulation
In-Reply-To: <20261229141946.941129-1-nithibert@gmail.com>
References: <20261229141946.941129-1-nithibert@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Hi Nicolas,

v5 fixes the stuck direction line on my QCA9531 board. I backported
both patches to Linux 6.12.112 and 6.18.68 and tested at 57600 8N1
with ttynull0 (rx_trig_bytes 8). DE was low after every tcdrain()
and at the end of all 7200 transactions. A passive receiver on the
bus saw 7200/7200 valid replies.

Reading the replies on the board itself wasn't quite as clean. Both
kernels passed 300/300 reads, but with a 180 ms deadline the longer
runs gave:

  6.12.112: 2995/3000 valid, 3 timeouts, 2 partial replies
  6.18.68: 2997/3000 valid, 1 timeout, 2 partial replies

I also had one partial reply in 300 reads with v4 on 6.18.68, so
this isn't new in v5.

The v4 misses also occurred with ttynull. I can't separate write()
and tcdrain() for the old 256 ms case. On 6.12.112 with v5 I saw
a similar miss: write() took 0.069 ms and tcdrain() 264.483 ms.
A passive USB receiver saw the request and the start of the reply
in the same read, with the full valid reply 16 ms later. The
request timestamp was within the usual range relative to write().
That argues against a delayed send in this case. USB buffering
and clock offset limit timing accuracy.

In a separate 300-read run per kernel I disabled and re-enabled
RS485 via TIOCSRS485 every ten reads. All 29 first reads after
re-enabling failed my length check on each kernel (29 or 30 bytes
instead of 28). The other 271 passed on each. I haven't isolated
the cause.

I've left out a Tested-by until I understand the extra bytes.

An LLM assisted with the backports, tests, analysis and this reply.

Thanks,
Michael
