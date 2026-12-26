Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320155;
	b=2OQGfMgbll7bD7KZbrFhSTXfMVV4hTTofvMz02GVG0hVq4a8ojLbwE3OrQh+buvemyfv
	 hOCniERDYA9mAWmFpjtgSItkYg6fbAnXvDg6pAgVYkb5Ge20LfuN+J4RzH0ICt/lr0eaN
	 i33rx3bRdbtJswQY/vgXwbkkZXtqFtngDcCNHXP7/TsK0YjiLeTDfoPVahiWOTh524irq
	 kC/xmUtws4tCuY1zDDqAYgzUNSJvzXghuwOO6fA3pXYYJUMAmJpnY9lpYE+1iS7FxZFLV
	 8d3GJBdsPT+lmEWd90zBxLyC1bHW8SzrJu6K4uiK7rAUhiuHaSFIQfQ1kVhV8XSKTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GYPQ3X3epMfY80ly9RXE+F1O+q5/MTcwtzeup1Cv9GA=;
	b=Dv5qUpMvQe6L1LFodGratsPtxW9J7N0T3FKALQotrDGTHwk5pFf54Dm+JAly+Mr85cCz
	 WC+Jd7iG9iz+22BDVPscctCTpabse0Qte2lU7hSVL/HHglm7R/1Sivhy3KmjDc/PS/tU5
	 /SpVlybMfh+sfTshB5N1ezCb+FUG5LfmQnd4dOWBEetvRo3n4khg+Zjdx0l3SU1bezh52
	 k+qjdHM1T9bDQrzeyGC0255eytxxWs2nWA83qrZsFYfvNIXKc+bv0WROHFp/KsJnThGkR
	 Rwnfb3LgwlkLKOnqK7srlIyf0IKd6CxqaLvSrtQpE7ablhI279dSxtsm4MFDpaopkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exygJTJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB41F606A31A
	for <linux-serial@vger.kernel.org>; Sat, 26 Dec 2026 21:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exygJTJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D61C1F000D9;
	Sat, 26 Dec 2026 21:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798320155;
	bh=GYPQ3X3epMfY80ly9RXE+F1O+q5/MTcwtzeup1Cv9GA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=exygJTJeeoSyUiHhQlGU+wz6nvto1ogm0RD6axn1/8IVmcF9QsmY3v6ef1f3yJpx7
	 xDbMaX0l1+WHZ6vhMZxWRh1JOnqo8NJHxe72tPCGdJC33tlc9Y17HKyXhkkAX+Sh4K
	 XjPAq8D1TEzZ0xyEWKgM5lSLYXWolYdVUuwGBlwXgKpKdmYPLui738ue/VszFTJOf4
	 9h6Sy+KLzfR2Zi/Fu+FAQpLOZ5lPYmbo/49X2P2IpiT6nnORL23RKtNG3feB0CPxJL
	 JHIrMPu1wkz0NkgJBp77i4QKbLyaUlHmdCXmUc/UkqUzPwho097zVcNRTGsBthGNA3
	 LFd+VXyjqfPEQ==
Message-ID: <sashiko-outbox-289257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: liteuart: Disable UART interrupts before
 request_irq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Perepelichnyi" <9884070144v@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261226211022.302303-1-9884070144v@gmail.com>
References: <20261226211022.302303-1-9884070144v@gmail.com>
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
Date: Sat, 26 Dec 2026 21:22:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] serial: liteuart: missing Fixes trailer for commit 5602cf99dcdc
--

commit f94b891b235603a208305f2949454641ca48b456
Author: Vladislav Perepelichnyi <9884070144v@gmail.com>

> serial: liteuart: Disable UART interrupts before request_irq()
>
> The kernel fails to boot when the UART receives a character before
> liteuart_startup() runs, if the boot loader left the RX interrupt
> enabled, as the LiteX BIOS does.
>
> The interrupt fires as soon as request_irq() is called. At that point
> irq_reg is still 0, so liteuart_interrupt() ignores the event and
> returns IRQ_NONE. The interrupt stays active and causes an interrupt
> storm:
>
> irq 1: nobody cared (try booting with the "irqpoll" option)
>
> Write 0 to the EV_ENABLE register before calling request_irq(), as the
> driver did before IRQ support was added. Characters received in the
> meantime stay pending and are handled once the RX interrupt is enabled.
>
> This bug was discovered while using the LiteX framework on a Sipeed
> Tang Mega 138K Pro board with a mor1kx CPU. The fix has also been
> tested on this hardware.
>
> Signed-off-by: Vladislav Perepelichnyi <9884070144v@gmail.com>

[Severity: Low]
This fixes a boot-time regression introduced when commit 5602cf99dcdc
("serial: liteuart: add IRQ support for the RX path") removed the
OFF_EV_ENABLE clear from liteuart_startup().  Should this include:

  Fixes: 5602cf99dcdc ("serial: liteuart: add IRQ support for the RX path")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226211022.3023=
03-1-9884070144v@gmail.com?part=3D1
