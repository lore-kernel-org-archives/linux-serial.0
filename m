Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026708;
	b=DGsgnBgtLooal2rhMICMUZuizoNhUcDAtXTxDU6bHiBFDUR3fc8GfZaBkKc3pmZDt7nS
	 VrEk+YADMhIZHHVkxVjYSOssPlm/Erdnf7XEkDJ3mBRbsx3vF4APgiKWeaYNkSor1NsqK
	 9mYv0lKwKIRWqrGx8DWrT45jBUmfjEZaVOly9ETbg0lkB6R/5M9qek0TyP2hJDyjE8ZE9
	 HoRsw7oA6wTFqxN0YNVtsaqiwgMdyaAIbLIqlJu9Y7MkZmDY1vRUO+51BV3bYD4g/jJCt
	 bN4QgYRaArnLnov1s8YTSxfYSfRQrmXT5fTAj8eMr2Ef1TCHGQPg0y0YFAtZUUY7lhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mdgZ3QSWMKkB1JLispoivTJtKVq+3kKmdMfh0eRO+6A=;
	b=2ZLrS8Xp511lPWf8/Mq5NE5YOBM5mRr0tUUUu1rzGF3rhkK4YBVat4P/H0w08kzThEtU
	 CwFJ6eTxU/NKJYvmgQFRfV2j8kYCT5L4mpTux8TSAYdMu1NlQ4da7xD3k5xKR7tMyjOJp
	 sdLUqGOhqZkd96NnMA4Nu87mrWxeMI2Ck6pU/yky/BJNC02X4BZTKzFqJKT8YMoquFGTp
	 gGuJW9t+wxCY5Pg6cC0t7zDWgvq8KIC5lyvndLbxpB2cconTjmkypRhGFnLukK70HMf8g
	 QqWZUal1G98MdeqmzebWO3yePGeY0JsbZ7UjGBRkyRvf8vnXu4HPKCLusFC5z3j6C7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLI2RgZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C7A606A31A;
	Wed, 23 Dec 2026 11:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLI2RgZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E3C1F000DA;
	Wed, 23 Dec 2026 11:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026708;
	bh=mdgZ3QSWMKkB1JLispoivTJtKVq+3kKmdMfh0eRO+6A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RLI2RgZPXgSmvj9gthIDvvN630+CLowfMe1Gih0rsWFsSGjL4Ikw71yDN9G0KgF+2
	 Oy8TkES8MB+6gWbCltK9uFbcQGFTOJdnXwUEdj6ujt0QJR5FoPJPgOGiIKO0aIXzv1
	 VXnLr3lljO+uMu7ek9dbzCyMalGswJS4nroCDzKQuze2IKFEVEFLjZq+/MNWCL9GSi
	 au9b47bQU2CVBFO660IvsWzlBX2zT0OBu2CiUIj0DoozxuR3jkEmX/e47M96dA4Rm1
	 Z38ormzZERG2SpsRR1nHqQeiRSbMxkxreFowt18nr6RNNkrioVtMdQxaO3swGMjbMu
	 MF98BeiNYDePQ==
Date: Wed, 23 Dec 2026 12:51:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: serial: allow i2c as child node
Message-ID: <20261223-meticulous-limpet-of-innovation-f896a0@quoll>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-2-johannes.schneider@leica-geosystems.com>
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
In-Reply-To: <20261223063303.990787-2-johannes.schneider@leica-geosystems.com>

On Wed, Dec 23, 2026 at 06:33:00AM +0000, Johannes Schneider wrote:
> A UART to I2C bus bridge such as the NXP SC18IM704 is an I2C bus
> controller attached to a UART, and its node is named i2c like any
> other I2C controller.
> 
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
> ---

I think this should be squashed with the next patch, because the next
patch is the reason for this change. This applied alone makes little
sense - there are no such devices upstream (git grep -i SC18IM704 gives
zero).

Best regards,
Krzysztof

