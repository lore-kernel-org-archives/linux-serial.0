Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907426;
	b=hxapRUooq1gHZ9Pnyph5waKvYCZ6Ni5hc0WZTFevkwE0amk8zJgb8yfZXrWITtuy2tFw
	 0oamkvMSiQgqEADNQrh/3ZazEwvJ58E68FHgk6xLyWR8/GphWTyXlzU3QmCwZmFRf1HKc
	 2X3MdW9WSy3X1Bz1WYgw7Y283BEg3ktKfHi21ojM7dVbEQa0H6csifmepJSuWIN0KS8HL
	 uO5if/6vSjYP9EzVAy+zEQdZ1IZaKsLmLPQX/O+VO6tQl0oxikwtL67VTbLvra27iD1Bo
	 exS68sJBDDWaIBD/yqjWu5N2SSa5skzrwYVUBr8zzM6Xeo5lfdvY+qBwKlUkX22oytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bak0BJJiQcj4bH76Emo2PmMrSwC/FyCOYGbZ9OMu4CI=;
	b=IaUm3BTj6uH9veiFA5w/eJww77bizV920q5mWCfe99rWeltSwJF6Pkt5L3vfXUnWfXA1
	 ME6a/a+luRi2BYQ8Y2fAndCTp+M57sVz9cRX4ENveeObNSRdcmcuOzkLyC5GuWZXm0/3x
	 dC6yiIT161fLzVivTnpA4tCU8qc5eR+68SSF3W827QgvYu9VnQ8qrYieLefDJcffW+IBl
	 juN9RloRU7N1gJ62lK8GEfHLL4gAphmy0HLJB9CN0rAq3y2SUm04JP4vsUpqtLMSk51vh
	 XvHlPS+ltMiRrPWxSJtxjcEHMmkOsnck7McdFVF/5hpgopEDbYUEwL4HDkgZqwqkDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnryCBfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C97606A686;
	Sat,  2 Jan 2027 16:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SnryCBfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF52E1F000D1;
	Sat,  2 Jan 2027 16:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907426;
	bh=Bak0BJJiQcj4bH76Emo2PmMrSwC/FyCOYGbZ9OMu4CI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SnryCBfk0eXx5ars4U8L4zGN4fGt1cNlc7xt8CMRF1qxPl5zeuN4Zhaot8ezPtd33
	 8LVFEiyrqOfpjhovQDxFu/HEztYBAxGMBcuteNSKz+pO/MJY60JZH9z+phLd+rRllS
	 hhiTVuLBPPzVz69ltxdwhbX7WBJyEPMnjrFtWOe+3XTmM9i0tQF8r5kNRpCj1E/eKR
	 cFSTJ0zy/dskJqzNkITUyy9op2j3DsoEfZQ/9lu/z5w6rXbO80bQOkfH4esviQDNJM
	 4Zy9Qu8htM3TewcUKZIf9uiS5YwEurSzis93WrPGayyEs3ljJEMy8ARYuMAXW9mgUU
	 lp4JcvPJTB0sg==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 6.6.y] serial: 8250_omap: set priv->line before enabling the IRQ
Date: Sat,  2 Jan 2027 11:30:04 -0500
Message-ID: <2027-01-01-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.634-1-liu1298662399@gmail.com>
References: <20270101074558.634-1-liu1298662399@gmail.com>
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

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 8276a44f0a0b68c07b2331cc0058036ac4c4190d ]

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
