Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695622;
	b=k3E97EFEilXvd6iIK1g2Y3q/LAp/AwNj905oMuveVKNBL4UTKKrFOFOHmcSrPBDxX4JF
	 +tN3PvKkpbIUkIhPM+hQ4zVkLUb3BJsL8s1VunnoBQE6LlE6CYP1si2v2UBIXP38lS0iu
	 A4z43AvO1ZIVTeKe/i1iCyl1lCsD6gFAvZg/hnbnzznAyDVGgC4560lNZt3IN6JH/UrvO
	 arG5Zbm6BK3QS3soDA3v0PAauEXvHsSREOAQ8HYQ92VfPheibVgJefaJNSTddPFQUrJsc
	 tMue9V89u8anAtREmmWvxE5JoktiPZcfVljkCV5rQ5l/GrI7LYBZePADta6+TEYX3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2opnhJzBw278prkIaZa/qG7h1Umh782WmhwGHvKL+Yw=;
	b=4MT0v+Thz8HQgrhwSWYpMPsjN4B3+gZl92n2ofPvI0nSGHytCO6rfoKvo4CQiLCrVPJF
	 FKCGy3BNZJ8UQ9DeWgmKcDOsYB7e8HW0kBEO+Rio60vs+rP25+gFDbBlcmKa0BXgcnauH
	 njc/Z7Uc30/3HAeXF5QSWigcZbC4dVAK2lyAo5C6yVTLWYAvhba2aMKFhgaafX8j8WRen
	 OfmrPpowXI2sO11zN28w8ErBcCS31AbzDXnRROMCm36zhIuxd186mi2s2nbG0iklptP5C
	 zAKsQ0lNk+NmQj7po/63PAnh+GCpO83D5AcmwswQP6qku6KfrPCmEx7oovO19Nug7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al0b2qud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62E1606A33B;
	Sat, 19 Dec 2026 15:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Al0b2qud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F5D1F000DB;
	Sat, 19 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695622;
	bh=2opnhJzBw278prkIaZa/qG7h1Umh782WmhwGHvKL+Yw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Al0b2qudlMf5GwBor6+7XZYB7u8l4iQ83D2BsqKiwiGtw+O/fM9DSFX5VthGTb8/b
	 pV0w2nVctoSDCd05hamfhWpj7joenYFYjMtytQtlxsqrjg5B6eclfoVDJuDbocJnCT
	 7v7H4j41Vsix+qZoXJaBo1f1s1WpENL9NwKHyQsggm0VEgK8AaoHQ3qJGM24GzgwiC
	 8Ju8qF5diQugIqJBs2Uk+G+EwDZ5DYoFefTGoc4PA+zlfZBFekaG87aaYwdCn+7v73
	 QLAHpsfTccQpWwktuYJ70O1SuAuxtSkLhT3gw7KBB5OYaOXe3y+x9hi49Fkoc+DdhH
	 jP8LcBoUyReLQ==
Date: Sat, 19 Dec 2026 16:53:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Conor Dooley <conor+dt@kernel.org>, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, linux-sunxi@lists.linux.dev, 
	Samuel Holland <samuel@sholland.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
Message-ID: <20261219-vivid-evasive-meerkat-f78f7a@quoll>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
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
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>


On Thu, 17 Dec 2026 11:58:41 -0700, James Hilliard wrote:
> Allwinner D1 uses the same receive trigger encoding across its six UARTs,
> but their FIFO capacities differ: UART0 has 64-byte transmit and receive
> FIFOs, while UART1 through UART5 have 256-byte FIFOs.
> 
> Each UART reports its FIFO depth in the FIFO Clock Control register,
> as on A523. The D1 and T113-S3 register maps omit the A523 RS485
> control and address match registers at 0xc0 and 0xc4, so sharing the
> FIFO depth field does not imply compatibility with A523.
> 
> Add a compatible for the D1 integration, also used by D1s, T113 and
> R528, with snps,dw-apb-uart as a fallback.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




