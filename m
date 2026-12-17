Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497989;
	b=SJ5OIDGYdYR0J1oQpjN2iUW7uo/1tL6PfZ8wrTV5zHkqAHiF3X297PGe1nvDU7T6D61F
	 WxMMqc8OfkTKcoFC7I33LiH3p2BWwKPqF9Pq0dfHylQuIZpYnvuwAjob5LD7Gtyho+ZTQ
	 toldGOQHvneVQWlVhS9XxP+Vww60GWvSkK/duyPSMkssLGeq5bK6h4z7yYGAywXY/J289
	 A4bOaqUfP2FRvFzfJQTpibn2ntRKGqfz2WPGDF5z+BM9Lm4oV+c3nvFOjvs8F5aL8TEGH
	 N/sQecnke35A6it25oIU4i6DkE/W3KN4IJZot0g51+QDxisOlIuA1YLNB0E8ZNlSrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T3cB6H7j0wm8/KQAqlydC4+vf1jv8ZpK1sUiqeQa4FI=;
	b=4GCICknpJgLskPvGD4fB8pvtbwIjjzOzhhIXmXOBzqCct03G28Kv7Tid9/xGR/mg636q
	 AuNaIOybifxPOJUzVsd9T+j/q9V6SUEz7P1M9YqX1stlfTQ3ZNP/WOfR3QWo5ZnLqAR5i
	 C15n1mt7WekF90xRgZTW53Uh6eWwYeFekV8wspuAhLQZOjrwiUHtcze1yRRkxJdxFPBGv
	 wUOLZMYNuFFYrJzGHKSeF9IrUVfRO5SwEdK9RBsKEiTZHCsXrvR2TB/r+gdE7ohQcJY83
	 0hcwWh85bLKyfRPBOlnyI0qVVeNGtRTg9b8JwTObsJZDfVqSWyWpI5q+wocZ7gQvGQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9rixyMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89060606A680;
	Thu, 17 Dec 2026 08:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9rixyMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4DC1F00936;
	Thu, 17 Dec 2026 08:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497989;
	bh=T3cB6H7j0wm8/KQAqlydC4+vf1jv8ZpK1sUiqeQa4FI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9rixyMhsCE9CYEJKb8D0fwcbG5Mh5P3h8Yyjbmon10ztOtkgDSW6Mwx/LRLcHk1p
	 BcVGj2Gy2eiqqo29hxGNHH/EHMxJngqBeolVOtGsukyoqszwAbhmY/FwR1lDZVxTiC
	 5rawifuYB4fTZrD3gi5lHFdnxeNbnX3VojUJfDZd+lsc4YeriThbDm1/iZzS00FAcH
	 yWM0MbQI+21HTYFv4Vi6trPkKh8FYWvDAjSZKgOBtiLQDeKe+CBBMzI/88FucCkAdX
	 RWwj+ZvLwFVNERzOa0El/mYGjwlrjqARkmMAHn5rDLCpxHqvoWbhUp8ldOGAeM6VKS
	 xGvWYVbYXZUFQ==
Message-ID: <sashiko-outbox-274839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:59:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: allwinner: enabling UART DMA causes silent RX data
  loss
--

commit b553f1883d3536ab114dfecaf8b5f0c309ffa214
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

riscv: dts: allwinner: d1s-t113: Add UART compatible

This commit adds the "allwinner,sun20i-d1-uart" compatible string ahead
of "snps,dw-apb-uart" on uart0 through uart5 in sunxi-d1s-t113.dtsi so
8250_dw configures their 64-byte FIFO, auto flow control, and DMA.

> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>  		};
> =20
>  		uart0: serial@2500000 {
> -			compatible =3D "snps,dw-apb-uart";
> +			compatible =3D "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
>  			reg =3D <0x2500000 0x400>;
>  			reg-io-width =3D <4>;
>  			reg-shift =3D <2>;

[Severity: High]
Can enabling DMA on uart0 through uart5 cause silent RX data loss with
sun6i-dma?

With "allwinner,sun20i-d1-uart", dw8250_setup_port() sets p->fifosize to
64, causing dw8250_probe() to attach up->dma.  When a non-console UART
such as uart1 receives a transfer shorter than PAGE_SIZE and hits
UART_IIR_RX_TIMEOUT, handle_rx_dma() calls serial8250_rx_dma_flush().

serial8250_rx_dma_flush() calls dmaengine_pause(), __dma_rx_complete(),
and dmaengine_terminate_async().  However, sun6i_dma_pause() does not
record paused state, so sun6i_dma_tx_status() returns DMA_IN_PROGRESS
instead of DMA_PAUSED.

Seeing DMA_IN_PROGRESS, __dma_rx_complete() returns early without
pushing dma->rx_buf to the TTY layer or clearing dma->rx_running, and
dmaengine_terminate_async() discards the transfer.  DMA-received bytes
are silently dropped, and dma->rx_running stays stuck at 1 until reopen.

drivers/dma/sun6i-dma.c should track the paused state and return
DMA_PAUSED from sun6i_dma_tx_status() before 8250 DMA is enabled on
these UARTs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084023.1714=
215-1-angelo.compagnucci@gmail.com?part=3D3
