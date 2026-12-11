Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947369;
	b=HeDME9Nj6+9gP9tKd/Q6oIz9+G+bo9HiECH+ECSu/T0LhylOSYVBysUy876UANwLGile
	 JrBdun1ZFbRU5+iBz3P01sEYBkJDwpgKNheyu6lR+aE06m70IezJhH9BeTogTmDpRZsm3
	 QEjZtvtrarmFeUnC4wOvCPq94AWwAeKo/EeDyBALkZmlvPacYLco1KE/Jjg5mIV7M9URa
	 QM3W3csxEXTzZZCGspT8o1KuvLwRHWVyLJhJPpSjrOwBRHJ6OfzE4nF4t0Ut8H16DEO85
	 gUtyvP4Abo2p7extpYxjVUYuDJGKY2TOg4gw3oc9xma4aAliSnYirKxtzrnd2Ff8n9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4EkETwLdASKiJxDWiv+G2qKIN28EPMafIObg6dnHViI=;
	b=LuTdkO+JGjsQKwj6d56Px+5CAoseaetYJSCL6JphV2OH7SuuYqh9TeSeTU/KLDovFeS0
	 s/tZb/CVCY5osZvP+DpGdFIGMlB9tvgRvYcr58JXzO3wJB5HrUr5RV+aNUgXvQjiT8mET
	 gJ7GDvlPd6DxNT413EnJ0hA/zHHQeKIYJYnQGZH1JhzLKRAuJV2ElL7f9q4SZSphePEN4
	 D751P9kRfy0IiBcsusGWu8ntS6jFB1PfA5zdYPyLjJ9Emvgq1vqeSIQaPfRV68MlaadPx
	 +Hx/yGSEVDwiG5/DK6AcrGl6ikveeOnaRcfI/73GTfE4h/ng4szA27RDHOQRR8kDqhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWKD3euj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5096B606A31A
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 00:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWKD3euj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F279C1F0093B;
	Fri, 11 Dec 2026 00:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947369;
	bh=4EkETwLdASKiJxDWiv+G2qKIN28EPMafIObg6dnHViI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWKD3eujlHijha2NV1DLTNiySNVhD773d8/c4qQLsy3zRcGfj2LMK4ok1wFhNvu37
	 g+Z7VP3V9LxxXSHG6GLJpo7DwyiJ4f6mUlmNkLuAcj770WgDCMGIaM58BVqzZF7iPC
	 TZCLZrPxC/6HI56gVPnNb05SgB2yxT9Un50Zu1BzwS9qTg31Kh/fNLVbyxSMoJqnTd
	 t2UVD9nOCmpVbU71gZJYFGXcduSW0uhhgGp9W2NwzysqAzfOTu6zrHm2zp40XvPcZu
	 WjYlzXu4+uCBk8FwlK6RKWU6A/MK1TNc2AKWdRMPn2aZkMLFQEtSCBOcVTiQfD4bf4
	 SODt5Q+cZiCrg==
Message-ID: <sashiko-outbox-262229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] serial: 8250: limit peripheral-controlled TX DMA
 to one block
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-2-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
 <20261210-submit-serial-8250-dma-tx-length-v1-v4-2-e955a693166c@gmail.com>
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
Date: Fri, 11 Dec 2026 00:02:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: 8250: Fixes tag cites 1788cf6a91d9 instead of
  59449c9dbdaa
--

commit ab70058d3f54a985899125844e78b0659bc6b142
Author: James Hilliard <james.hilliard1@gmail.com>

> serial: 8250: limit peripheral-controlled TX DMA to one block
>
> When the transmit FIFO wraps, the Renesas RZ/N1 UART can signal the
> end of a DMA block too late. The UART is programmed with the sum of
> both FIFO segments, but the DesignWare DMA controller uses a separate
> block for each segment. A transfer can therefore run past the end of
> the first segment and stall before completing the second.
>
> Prepare one contiguous FIFO segment when the peripheral controls the
> transfer. Limit its length to the DMA provider=E2=80=99s maximum segment =
size
> so the controller need not split it into smaller blocks. Arm the UART
> after descriptor preparation succeeds and before issuing the transfer.
> The completion callback advances the FIFO by that block and submits
> the remainder, including any bytes at the start of the ring.
>
> Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

[Severity: Low]
Should the Fixes tag cite 59449c9dbdaa ("tty: serial: 8250_dma: use sgl
with 2 nents to take care of buffer wrap") instead of 1788cf6a91d9 ("tty:
serial: switch from circ_buf to kfifo")?

The kfifo conversion still used a single scatterlist entry in
serial8250_tx_dma(), while the two-entry sgl[2] for wrapped transfers was
introduced later.  Citing the later commit keeps stable backports scoped
to kernels with that change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-submit-ser=
ial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com?part=3D2
