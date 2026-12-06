Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592262;
	b=Du5ip3avQu94u8x1t5bnmj0RppCMH4uj8hz0lhg6+GuZktNeDxncjkM4jYmaBmluqhPQ
	 wKq0EVwJsjN/bTSP+7FYzeDZV7GFmSmsIC/j2k1V6fmERJpPQsWF+53iX2jJfIqyA5V6K
	 XcYLCctmfAzXhzUL9KVER3uWcOlwHNsRn1S49QTHdZnGCf4wDuCo57x9HMRANNCSgSjdE
	 2hoUJHfu36DLm6+UdD/VO8jYD8cn+s0VlJJR5m3gCij7MN+oKhnNLvgFwWeOgUNGwL8g3
	 MQVHIIjUasvFnqvMxZT4r4alLA+0FdrztO2ADSSlZJFRSdnT6KJ6T/E6uQgJBPLGLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+MOm7rPq+5yOe72OZMsraq+toZqAQrPeVoYVUXQ2gQw=;
	b=kelIw5HjM3jJMEaR4CLeZRn/lBzSpQwOlEJAMdFCi4zjFH9TUroqLMfuJsC92ikbI61j
	 vaZCsA4iPISN9oengNBNJ76OsNAklHcgtZEVieo24YRVLhSnoPv/KpN2Cap/wouqvzDgE
	 +8WFY5Xp69tzQ5lsw1woscnoEuIH7LzWa392z6lQHjaHVVAg8TlOSbqsA62yEAhihivnk
	 aipddU4BrJiXB3zzBloiGpQdAHhXcruwl3dDLIJ1aTzBswgxrvkDJWCE9EGjPjpnHoaOY
	 EJrK+tCkr+tZuQSw/PdsXcNqf9Ch3tHjaY+U9RzOV69Gwm3YwEFIw2V18X9aHaZqr9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgyVJRcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284DA606A322;
	Sun,  6 Dec 2026 21:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgyVJRcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6131F00A10;
	Sun,  6 Dec 2026 21:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592261;
	bh=+MOm7rPq+5yOe72OZMsraq+toZqAQrPeVoYVUXQ2gQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UgyVJRcb3rQyISOJYq8ADy4v16XHbCPNCmFQ0xtBrPB1rrHHADsGfSu0ii3LEMnbZ
	 7sEFnxqOuTdlAbu1ziLTtl3sZBhkdhmCHODtT/HW/CBaufnqFx4Shs7rtlrcoo9rKI
	 NNVvQatyzQipAxY9OaNXJGo71UCc7JBxTFSimsbt7X4E7cgZWJBo9A4u+2YjKtz1N1
	 /5AsKLFJDRRlhspsG24pv+03IlWQl46OkPAyaBDJtNj1M6qZtOGG/V2Ap4Xmok3qad
	 ov2H3Q+WCzxmIJfuowOG4+Xo9krKDbn0kjdfwD6c2fB2rDG7D33/KOk2fvw08pZK5L
	 HxIZvrPGa9Hyw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	John Ogness <john.ogness@linutronix.de>,
	Lukas Wunner <lukas@wunner.de>,
	Gerhard Engleder <eg@keba.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Ruslan Valiyev <linuxoid@gmail.com>,
	syzbot+9f57c1b2792029198fcf@syzkaller.appspotmail.com,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] serial: core: fix NULL pointer dereference in serial_core_unregister_port()
Date: Sun,  6 Dec 2026 16:23:59 -0500
Message-ID: <2026-12-06-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-serial-618-v1-1-ed1f370c3295@certik.com>
References: <20261205-serial-618-v1-1-ed1f370c3295@certik.com>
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

> Return early when there is no port device, and read port->port_dev
> under port_mutex.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
