Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745912;
	b=na9SEezw+P9+LpSZ4tPriwbZoAfym3Lhb/LQc3zCHTk8aUQOumVMmOf/A8qgcEdraCIS
	 vByjI4krcCEKbUR1gO6vDyBuXrn2h9F9K1GYZG2Bmi+bwoPLJCDBj3IapItZO2Kdj84LI
	 eSdE4dTrf3uPZu9pfRcL2EQd1sw/Qr1kHPafEVRAQGX0CDTa7Fmjwu9JAzlpvzEtAFzPs
	 +FJcQEflST0hnOKcUi8+J3NI5cEllZJLLGiSwF8yFyVStooVLAj94hrgG70bzmIMTkA7Y
	 haqYLddT8ugJ+LN4uqriPSycnLeUW/yKSYq99RFCoDTRrBcymVq5wE7YA6WbNXcTLkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745912;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gf+BSLNCpy2fTQr4R+bMNS7bvE8Rrhx2sumSoW3YFmM=;
	b=WPvw+dW5JE0I31RlhOemJ9G7BqSW0vqpXD4zte/e+hoc49u9zxp5yYS86oUO59g2ww7d
	 b658FlqCGfrFCBenuXB5MKsyDrsMj3UxfcKNwvS/1m7w53HtBxYJwf/7KmYb7iRnzwzpO
	 0pZWx8HWHB2sUzXi166EWHTbnmL8gD4tMOagX0nOKgE/LJdUmehtoR3LPZ+SLHhAkgV5O
	 RzUqU32TAXuFkV0qmhXZo3zcsufjd184Z/EEU5WIH5ZuCBxz7RJVh9TdCxBMvybVPPNL9
	 /1vc0GAifXONx68ABzHPhPzWXeogR7Xl4dF2416V51j7pzV9kLCqCzFQ5POS2yMLvIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmH4N53D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85678606A686;
	Tue,  8 Dec 2026 16:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmH4N53D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275081F00936;
	Tue,  8 Dec 2026 16:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745912;
	bh=gf+BSLNCpy2fTQr4R+bMNS7bvE8Rrhx2sumSoW3YFmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZmH4N53D+jd+xSUSImn72v6cYv/kh2Ft0TZR8OpUjbitciNoky8exhtEEjtdwBLPr
	 1Gq+vora0z10VWi/gA3gjrbi/ypulUIt+Z33YCTwwlVadWjuQUT6aX56o9oFn+AnlT
	 +2OFEmkPYCM+Y6eVBxAGx7MnqTi4vYSUuyRA9LH89Y37vn/wgq0C4/pvSAZ5cm3Uob
	 Jjf+3QlXVGUPh1OiQ5/VqZG677niD0mtjjsgiebT+Y5GPtjwJWIjD/+x4giyCMhZs8
	 MGbjJmE22yxmM7T45KBAROFXI6gIDqzUjLR2Zzr6q9M/E0LyfeQj+TmR8L7ctDmKTa
	 47NRiS2UhF/Sw==
Date: Tue, 8 Dec 2026 10:05:10 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: =?utf-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
Cc: linux-stm32@st-md-mailman.stormreply.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Le Ray <erwan.leray@foss.st.com>,
	Fabio Estevam <festevam@gmail.com>,
	Michal Simek <michal.simek@amd.com>,
	Fugang Duan <fugang.duan@nxp.com>, linux-serial@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Matous Hybl <hyblmatous@gmail.com>,
	Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Miroslav Ondra <ondra@faster.cz>,
	Markus Probst <markus.probst@posteo.de>,
	Frank Li <Frank.Li@nxp.com>, linux-arm-kernel@lists.infradead.org,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Radu Pirea <radu_nicolae.pirea@upb.ro>,
	linux-kernel@vger.kernel.org, Jiri Slaby <jirislaby@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Richard Genoud <richard.genoud@bootlin.com>, imx@lists.linux.dev,
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-spi@vger.kernel.org,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>
Subject: Re: [PATCH v2] dt-bindings: serial: Move rs485.yaml reference to
 serial.yaml
Message-ID: <179674590976.432675.18425873207809287611.robh@kernel.org>
References: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201-pl011-rs485-v2-1-35dd1fdf6d97@gmail.com>


On Tue, 01 Dec 2026 08:32:29 +0100, Kryštof Černý wrote:
> RS-485 support is not specific to a particular UART. The rs485.yaml
> properties describe the transceiver attached to the UART and how it is
> wired, so a UART binding should not need to opt in to them, whether its
> driver supports RS-485 or not.
> 
> Reference rs485.yaml from serial.yaml and drop the now redundant
> references from the bindings that included it next to serial.yaml.
> UART bindings that reference only serial.yaml, such as arm,pl011, now
> accept the RS-485 properties; dtbs_check rejected
> linux,rs485-enabled-at-boot-time on the PL011 UARTs of a BCM2711 board
> used for RS-485.
> 
> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
> ---
> dtbs_check rejects RS-485 properties such as
> linux,rs485-enabled-at-boot-time on PL011 UARTs, although the driver
> supports RS-485. As Rob suggested on v1, the properties are not specific
> to a UART, so reference rs485.yaml from serial.yaml instead of from the
> individual bindings. Thanks for the suggestion.
> 
> An AI assistant (Claude) helped write the commit message and this
> cover letter, following the commit-message, find-fixes and stable-tag
> skills from Sasha Levin's agents branch
> (git://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux.git agents,
> d8d07dd58c62).
> ---
> Changes in v2:
> - Reference rs485.yaml from serial.yaml instead of pl011.yaml and drop
>   the now redundant references from the other serial bindings (Rob)
> - v1 subject was "dt-bindings: serial: pl011: Reference rs485.yaml"
> - Drop the Fixes tag
> - Link to v1: https://patch.msgid.link/20261121-pl011-rs485-v1-1-0d18008f4a12@gmail.com
> ---
>  Documentation/devicetree/bindings/serial/8250_omap.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/atmel,at91-usart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/cdns,uart.yaml        | 1 -
>  Documentation/devicetree/bindings/serial/fsl-imx-uart.yaml     | 1 -
>  Documentation/devicetree/bindings/serial/fsl-lpuart.yaml       | 1 -
>  Documentation/devicetree/bindings/serial/maxim,max310x.yaml    | 2 --
>  Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml    | 1 -
>  Documentation/devicetree/bindings/serial/serial.yaml           | 2 ++
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 -
>  Documentation/devicetree/bindings/serial/st,stm32-uart.yaml    | 1 -
>  10 files changed, 2 insertions(+), 10 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

