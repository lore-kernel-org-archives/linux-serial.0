Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026899;
	b=XjVUYeMvtGF+DlQkIVxXYJIvCbgmV1mJB61a0JqqsFhHD9f52lsvAFLgwBnCLVMagbIu
	 TOJPvil71eR53431lHd0eMB6IEIhI0Cv074q4EtKg8PGe5sTdg7Qy+8x1O6Z8b+YeAhwT
	 eT6j2uJZtjg3M3o4YaYmLkXqGWluOdty6Q73qaw9siaf3OG6wZ3yF5yT4G704RKnpymSC
	 Vy6bdc4Ciq87mNCsaUKOFEFoOjL8K9OAM27s5/CPC4w4I72Yg2rpN/2JRd41uH6x/EY5z
	 z1rfPkc+MOI3+r+fJLscZlimUY5/0TJ65VSPGTZ+hEhWOGPdG2bMMyzAepA/6QF61TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rOfslUoia/jx3nz65zntAQ0QiK4X7UnrtH7mTbWXwTk=;
	b=MqipNLXZ/8AHLLhnFXbxe1MlJRxFJ3X+VPQWEm5E9xah87pLyfPL9PM/Rb3kNlgzTpZL
	 slcPqfPdC8pRLrBOP55mJYUI/oiY/QsagLM5bf7FTOtn8z5Mfp91ZtZN+V6014/Z+0V+0
	 mGu3Qp8PKCfx+qEUJzXz8y3C1lF3Szk6ot3NHABLWGEL/q1wj5bDJsRsWO+uznX9I++C6
	 Cuu3UIjjHZEwwNPDaEVDgYWeXPc8LZ2rD8gCrBX7/DIWOiCN2MZezDGIMkbt2zlssY6XB
	 88/xvppBZWoeXNCo9MJKnxT9Mp+GnCuQ7JjhXVFDkcfbhRvCwFXOhtFSwOEs7BCB58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUGJCPsf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3A3606A31A;
	Wed, 23 Dec 2026 11:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUGJCPsf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160E71F000D9;
	Wed, 23 Dec 2026 11:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026899;
	bh=rOfslUoia/jx3nz65zntAQ0QiK4X7UnrtH7mTbWXwTk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CUGJCPsfPwUyHmzXu6FIKnojYe6JyZvLnM9GildZsfMvvE4VRhbhbQAySwDuRNjz8
	 pwIoNOD+b/tNxSUg1WEz+ipP4bqlUq7Y8cn/DYWb4OKd4UfW97CaivNJT0qJotiuoM
	 t3jvme4rLRE804d+Do+4kRW1lkalYeu2Ix/XcnRyr3X/1BNt77K/Z8ZeI7Y4/SjpGD
	 ZIAX390ngxY5QacRM6Ovd5H+9tJ+SueISk4+PtSBJ4a/vaD3ybA+16Ea3OdVg+MfGs
	 MgYoS1rDIHlCpFUqNc3DAomGE/unKDZURU57cxB2vRMyhkS8nE/LEfrJ4k8fGAOEZJ
	 py4SVEUERkWCQ==
Date: Wed, 23 Dec 2026 12:54:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] i2c: sc18im704: add GPIO support
Message-ID: <20261223-truthful-enchanted-smilodon-b7a5ef@quoll>
References: <20261223063303.990787-1-johannes.schneider@leica-geosystems.com>
 <20261223063303.990787-5-johannes.schneider@leica-geosystems.com>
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
In-Reply-To: <20261223063303.990787-5-johannes.schneider@leica-geosystems.com>

On Wed, Dec 23, 2026 at 06:33:03AM +0000, Johannes Schneider wrote:
> Register a gpio_chip for the bridge's eight GPIOs. Each pin is an
> input, or a push-pull output; open-drain lines are left to gpiolib's
> emulation.
> 
> The PortConf and IOState registers are read at probe and shadowed, so
> a bridge that kept running across a driver reload keeps its outputs.
> Direction changes write the output latch before PortConf, in one
> command, so a pin turning into an output starts at the requested
> level. The bridge has no interrupt output, so the lines have no IRQs.
> 
> I2C transfers and GPIO accesses share the UART and are serialised by
> a mutex.
> 
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
> ---
>  drivers/i2c/busses/Kconfig         |   5 +-
>  drivers/i2c/busses/i2c-sc18im704.c | 212 +++++++++++++++++++++++++++++
>  2 files changed, 215 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/i2c/busses/Kconfig b/drivers/i2c/busses/Kconfig
> index 7a7df38cec5b..da08595da955 100644
> --- a/drivers/i2c/busses/Kconfig
> +++ b/drivers/i2c/busses/Kconfig
> @@ -1459,10 +1459,11 @@ config I2C_ROBOTFUZZ_OSIF
>  config I2C_SC18IM704
>  	tristate "NXP SC18IM704 UART to I2C bridge"
>  	depends on SERIAL_DEV_BUS
> +	depends on GPIOLIB
>  	help
>  	  If you say yes to this option, support will be included for the
> -	  NXP SC18IM704 UART to I2C bus bridge, described in the device tree
> -	  as a child of the UART it is connected to.

You just added these lines, right? Just add proper text in first commit,
don't add-remove-add.

Best regards,
Krzysztof

