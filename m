Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441630;
	b=xdaFSumrEJ72x4dwqkDpWxMelVPRPtbZMn7wa5ZqUYFXafRW1uJHBgEMyBNmqcW7O2DH
	 Ik0mggz5u3mq3fRiynhul1gBLeBRzt1mc9KYpQkv70jVrL8OjRcREXMHaQvas91RqLkcX
	 /9vCsS13ds/rHiq5WYvbKZXstYdmdkY1fg2IXWvFFtvD1rrEoGIamgNct9fC76puokiDM
	 rveGllds+JypcnvrG1OkDrXGjyxxOEDRakfyZar0dHN54NAEyoGzbI6u4R5t3SjLLvev2
	 7BXMjB/w8Cs9zlxJPHF0o1xAcR6Crrwa8mu7nDADflVedrncadmD6w34z7I0Hcmr4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Aj2iGh3+4DZX3igFM1rWCrG2p5QLI6P7OLP0P1sIwVM=;
	b=hJDZ85pBhvM7V8h1K9Q+W63VKPaUnIQcw1UVL0wTx0rrCLnKyJk2CZLztzItbbQyhXUh
	 jkmOrHbCHHtenX4MU4YWww84cO2aTRVXfklzCwYDcfr7LcH1LWiV+6eFoPm9m88go4uBd
	 r4VO9ogyQktBuII+hMdMr9Y392/1uC06g9OxHWtooVMpMavwIrg1NJFeIQkBGDGQge5Ts
	 zEoMRUCM0eXmorjeUzAlPlmSNSUVqe9FdZWky4vVsyKHBNj45J+vszOqDMeoAAwbp04VH
	 qhkp5J8ggZyRdGhGRQOC8yE//fLWwl4ZJcLGJmh6cogWv5LcxxNZDHCPXPVoZpxVbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fp0pHfhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B562E606A682;
	Mon, 28 Dec 2026 07:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fp0pHfhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8C81F000DA;
	Mon, 28 Dec 2026 07:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798441630;
	bh=Aj2iGh3+4DZX3igFM1rWCrG2p5QLI6P7OLP0P1sIwVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Fp0pHfhIN0VtVdCfTPzB+fqIWH0BPM0o6s40L/a/P1bQOyYWBkhH0dOughuFK5c26
	 ud3w5IeUwBSH4r5zbF84QhbqMJ6zJyOYesUtD8GB8PEqYO5arjdpWL1Ei14urJ2xsv
	 PfaAdhQLjmJUEOZTqfbyhqVBtLxhDu7v0zaOeyVBLLQ5jHQMCGlZOWSSmgVjGyk9iA
	 8qBioHVA/jWaadKKo8RA4EyIZhtpguBEBqWpvIe324plEyLhVYvFHWw/KKC3RKBv9N
	 fA0comEYTK/xIx4MwRlhoiBCNtX33KyiGxytgjagu3yEydZi/Jm0XYO0jDT89UGOn+
	 YJOobuhrHWLDA==
Date: Mon, 28 Dec 2026 08:07:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Rob Herring <robh@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-i2c@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C
 bus bridge
Message-ID: <20261228-inquisitive-emerald-ladybug-0a3fae@quoll>
References: <20261225092235.1647033-1-johannes.schneider@leica-geosystems.com>
 <20261225092235.1647033-2-johannes.schneider@leica-geosystems.com>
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
In-Reply-To: <20261225092235.1647033-2-johannes.schneider@leica-geosystems.com>


On Fri, 25 Dec 2026 09:22:33 +0000, Johannes Schneider wrote:
> The SC18IM704 is an I2C bus controller that a host drives over a UART
> with an ASCII command protocol, and has eight GPIOs, described as a GPIO
> controller. The GPIOs are always there, so the GPIO controller
> properties are required, as is the vdd supply. The bridge is a child of
> the UART it is connected to, so serial.yaml accepts a child node named
> i2c, as for any other I2C controller.
> 
> max-speed caps the baud rate as for any serial device: the bridge is
> switched to the fastest standard rate its baud rate generator divides
> exactly, from 9600 up to its maximum of 460800 baud. clock-frequency
> takes the usual I2C rates up to 400 kHz; the bridge runs at most at
> 375 kHz, which is used for anything above.
> 
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
> ---
>  .../bindings/i2c/nxp,sc18im704.yaml           | 85 +++++++++++++++++++
>  .../devicetree/bindings/serial/serial.yaml    |  2 +-
>  MAINTAINERS                                   |  6 ++
>  3 files changed, 92 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




