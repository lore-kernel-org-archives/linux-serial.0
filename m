Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503389;
	b=mhlOeY//sH3kw9PoR7/SA0FzloHi8/QmfLX2ruj0v6DTup7eCdtb55OjN0gtVvVhN158
	 NEiI9ubrHYp32EviSVsL9MCvqgWbQx0SE/BAepdmDpj/VbYYZOzuJ9g19YSZSU3UayROR
	 lCkOuCXlm/QeK8UqzxW/wO57/BzpbRLUA+UZ4RqBVP6r588dhsCWlLImqGNGcKkigRX0Y
	 Eq49gPyu3uVADch5HbYj9YH5cUw7q51tfeTejqfR+CJCVJ+wy6gji0oosLHJ0e/PrFhTl
	 CWak+v+7YoJftLTAyI9alaK+MAPViGcooD6uKvuLGbBe/b5vNo5CZDzptYTvL5XItQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503389;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=;
	b=VkAH7KiTU8Ct/3cW0vxPaBTf7ZaJfB/QSbDDbc7OXn57HIrZMLLfb0nKitw38cXsMkFH
	 VVO275sCfuhtCi1QEeQz+zhg9uvsIkktR10oS+j/8+rpBWoLwqAjI2ERByONMgpfz+YJ+
	 80jup5/q7EAH2Gmw4QS7U+MFGSyYBN0ijj8y5LXlriNAkRp3NTLUXsNKEN09MewOLCkyS
	 QRrHoJHguR2nazLc8hDW57JX8DxUxWWA/yDB4o5UHq0+s+HHpRielg5CgwdsfCMBHYFRL
	 ECNH1zw5gJqshTlJLpdcuFr/GLTXg/DiMtrAeZOOn42CkKEDo5ciMYf5IhabDyLzBoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6AD606A31F;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ltAxC5rf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395291F00936;
	Sat,  5 Dec 2026 20:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796503388;
	bh=yt3cPa/UGXe5LX9TJ6cQ+k1Nq6Al4syPMpUKsi7/eqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ltAxC5rfrmZTWF5K/7E1xRxbUBo0tn543fg+jUEvdS59FUIeIFxByzs/Ws9SUPiE2
	 +McViEhbSO78uUaQt7bKSYZjmJwLD1nvZa/Z5/oRxdx8uf3w81eqG5MLpwR2yavci5
	 OE8j/Z+VO8hRCc+inohdwSiQY+5hh8RupTVr5j04=
Date: Sat, 5 Dec 2026 21:21:55 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in
 serial drivers
Message-ID: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205063536.2519566-1-praneethb2002@gmail.com>

On Fri, Dec 04, 2026 at 10:35:32PM -0800, Praneeth Balasubramanian wrote:
> These 4 patches fix bugs that an LLM-based audit found. The audit checks
> code against the rules stated in kernel comments, such as "the caller
> must hold this lock" or "drop the reference when done". Each changelog
> explains the rule and the path that breaks it.

Your tool needs a lot of work, please be more careful.  I'm dropping all
of these...

