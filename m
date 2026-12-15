Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368036;
	b=18ob+B4ogYwAKILC6VaqjuvUeE14F7cyxe6NmMRv1nCedlnyBIDMkmw9rkZAZkI/cpCh
	 98HqQpPhmggP156fqb+vk7dyeZWweh9jJCc6XyhAcSkU/PzWLTuhNTwLeXCaGce3dXr5n
	 eO0n+TeBu0FaqEqG0LEhld8nMa7LAkE6gsJRFiy0GOgHR57tuhh9vqEP9Bz+rxWBuonA+
	 cm7T2CqCJXKf07Zgy0BKpOz7VgaEQmxXKwNb1BJarFPO8wd0xL+iA4aGAm5FjSKg3BF59
	 TiiG+JOTIqIeL9UszGkYYk2l9IfxvFrToJGhKxSZqyit5giR5Z4+fvOReV6knj2iEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368036;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o7GEqI18c3+IvZN2q+jC+53BgHJAmeou1hqO8TOx1DA=;
	b=jmday77EXVdD5WUmpW6yxuOzTV+gJ1Nx7zCXYck+Zo2F5Fo3IG/y9xwIPkNqk7yUI+d7
	 7Mt4EalpFRlwLpOYB8gSTKtKGNX1h3taE8j3HDOm6uYF+Xj9Qd78FTfDU6oI8vo6Wcw7o
	 AdXfq7VGvwNxNiT8whw3NXLYYfrqsKZE3sqgTHjYRq2opLFjTmBk9kQ+Fr9HKpRR1nS2O
	 5MEgQ9BEwH98BKr0TdafpqD1XNTrUaFeemtUyEZv9vRzEbt8kvDdXqP6LvZlu00sEGhlo
	 yEeaO995jBpvuxWNu4qMuAJoKYcVM4G7rsnsGGqawjU+enegvjjbz4maWrqfaiFFHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZJEO6py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B550660A3839;
	Tue, 15 Dec 2026 20:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZJEO6py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DB51F0156A;
	Tue, 15 Dec 2026 20:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368036;
	bh=o7GEqI18c3+IvZN2q+jC+53BgHJAmeou1hqO8TOx1DA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KZJEO6pyyFboW7nZhOo7oDyj+I+DSYSKvgPT9tPCayQe6SvL5hXZhNQUI1VBWQfQi
	 fLBM1FHs3d91NqTLhwvbR0NS2Bzny/j9xcawpxUG22mmIsXIU2Q8Zr+FXq5uMbEgq5
	 txb+r5LtwmWPfPjXVyBwIs6fwyyV5fZfazoE3Ky4Oyf8A19OOsjGwLBCfqU6NKsToQ
	 gcP7HjaYMDanIB9ZIR2s8E//EFSFuEdJdFigw6pwYr98OMh7EOHFxVNtVwKpqKspIy
	 /c7ZzL4ed0RuncrcFmanlLsH4Bm8kr5K/6QznZHQWq3DADn4ajNIP6YFSa6ei3oOp1
	 4vmtLefpD/jlQ==
Date: Tue, 15 Dec 2026 14:53:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
Message-ID: <179736803409.63484.6716526019441377748.robh@kernel.org>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
 <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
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
In-Reply-To: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>


On Sat, 05 Dec 2026 16:56:29 +0000, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
> 
> Document the serial communication interface (RSCI) found on the Renesas
> RZ/T2N (R9A07G076) SoC.
> 
> The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
> serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that
> selects between the PLL1/PLL4 dividers and an external clock input. Since
> the clock topology and the resulting clock handling differ from RZ/T2H,
> add a separate compatible instead of reusing the RZ/T2H one.
> 
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
>  Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

