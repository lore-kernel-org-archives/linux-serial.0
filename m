Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026784;
	b=06nfwA5JmG4zDzx5mojLqb8DZvH6Up8qPHGbMS7kKBfOoITQ3t12eGn16Y1T0asqGCmJ
	 45fAHciNa4q4BzGiLlssr7IEqMsyYd36fZBdq2pefVnfd/3TgF5UbiFN6odJut7BoKN/Y
	 xgyb/5ovRoso5jAx6HpCki1+UHJ9o5Ljj1YCD0ygIYD0viRjzyYykE0fR2/EcyF8PmpzH
	 sCUQAGxmPVhCyCy0HXML9b2TgWujLzKLjSotwPIb5d4Y7+ZyDerzUdPqz+HAx6KF5KuR1
	 seXiwLgzAYb7m7zn9ahlHa8B9fgt4k7q3W1gZCBi7x3xxkyKHiGcfmZdNSr7eJ7gBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=r1AJMu22V/619BjtiCNYHkjYTbBQW7FlxXV7GIQ/ulA=;
	b=qpIXUBOY5i0FGZ+l1cwh6FHsaE8UzRTjrM4cSpS6Y7ZJ+WS6YXajpGjNxoOublm8m0Ai
	 tSi47FO+YqLY7GA5/ahcgDQaGYNQngKHrk//bbo5TXF0cgvsSO1NtpeDCkuXmvaKztBIv
	 0xvOE6Z7Rw08VBJ+O2G10ECYFcJ34UW+V3SARE59I+OoJ94HhQNDIaKl47vQRISsmXUdE
	 iKlUZTjyGv8n22dwx+ovZAQ0WpXRzfIP6O5lkUY+PhiH3E1DL0N6mKxpb387ylkovmT4Z
	 ap50L/5L2S27ze5iF2CT8YrWi8KUhKWWhsuduEWSnkGZZIY2ru0v6NYD6yhHRDVhNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxUOH27i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA9B606A31A;
	Wed, 23 Dec 2026 11:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxUOH27i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7186C1F000D9;
	Wed, 23 Dec 2026 11:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026784;
	bh=r1AJMu22V/619BjtiCNYHkjYTbBQW7FlxXV7GIQ/ulA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LxUOH27ik32VobckDc15G1aOABlfhN8G5pOWy/3Qy/wkTYye4seHevdE/FUKONwlw
	 abcjM22p3ze07XRvYits7cqupUUFt897pLsMqMtxz5oayV3eJZe77gQhN0+H7Wpk9u
	 okizg4Z9HmgeN/hYr947KMUh4rTfYWWt6EfnQ3Ct3eIeJX6axkfS+MAJJN3kjvxMM2
	 EiQJXmXuTJLyhVSPtGvGb40AEgCYMMazSi+UFcCddQ7mPrs77HYfzxp3t48kuPkBIs
	 DdvQHOYL9ZTLJ4PtSkjExgJj3434tlavGTOqaMxs24lHLocxbJp4Ir8qGTxHEopvhg
	 OlS4g3jRmssRw==
Date: Wed, 23 Dec 2026 12:53:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] dt-bindings: i2c: add NXP SC18IM704 UART to I2C
 bus bridge
Message-ID: <20261223-jolly-pelican-of-gallantry-0cfbd1@quoll>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-3-johannes.schneider@leica-geosystems.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223063303.990787-3-johannes.schneider@leica-geosystems.com>

On Wed, Dec 23, 2026 at 06:33:01AM +0000, Johannes Schneider wrote:
> The SC18IM704 is an I2C bus controller that a host drives over a UART
> with an ASCII command protocol, and has eight GPIOs, described as a GPIO
> controller. It is a child of the UART it is connected to.
> 
> max-speed caps the baud rate as for any serial device: the bridge is
> switched to the fastest standard rate its baud rate generator divides
> exactly, from 9600 up to its maximum of 460800 baud. clock-frequency
> takes the usual I2C rates up to 400 kHz; the bridge runs at most at
> 375 kHz, which is used for anything above.
> 

With these two binding patches squashed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

