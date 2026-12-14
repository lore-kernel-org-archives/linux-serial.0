Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273842;
	b=5rD8FYfFtOZ5TVgZ6UatoDShtx85YZ9VZaMcxBloWFv6BY86G4H9YQcDiqccUFBpRcxC
	 R5ZO+X5IwNVF3zwh3jQHhxMevvToxI7HXvZHIRWAFlYTqnqDS2iPE0jWHeJZMlYYbKryv
	 TEYU88qToLHYQVXbfp4QQyby6YHYuaDqhws1xg8/610o1QImgQttKyVt5XVYBCJGG+fse
	 JhD18dS9ESdZkj8A4ErXUz39cJMNWlMVnWjxyGS0C4NEy/y4R5hyguvqG6EU1+PbGGV51
	 6xpI1JzQC9xVLzgzzCuMPI5ChgXvauE3GwPXYz/Yb0I/LWmAXMUIlSyatoIbzI7QD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=swyyQ322GhH7jX3TllGH/k0Dlj3Ljgox0Hj1fBqzY9M=;
	b=ggdp2xKNBxYcWwumnquHuAuvVr+JeHAlg3VyHZNqLdyipiocX0G0dSNPaqdrfRIBFe6r
	 Anfq9S0t+9U3awrxCAIYOI7p4rBBoC5TNFuzmqtKfC5l4kLqKvJLABm6XiBAnhbVzn0FU
	 9Z/fueZcIyRS/8Vo2FXDCgrPuGOpA9HT7y0ngmnX1S+s8dNz7/jHMRbg7pzirTE+Z78TX
	 yb34k20f1fFuq4+DDXOknWrh7Hg6nd74sTZ9WzaRvMLoz46qoKe71CD8LjPkeyVLi/knu
	 pdCeyvTSc8NF7Mnt9qmHJnmvpTerysIThpuX57N47m/5+xQgT+vurpg7UddhgIpe+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHpX+xPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D59606A681
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 18:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHpX+xPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE5C1F01570;
	Mon, 14 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273842;
	bh=swyyQ322GhH7jX3TllGH/k0Dlj3Ljgox0Hj1fBqzY9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mHpX+xPldjwx/DOQEFymL4+Oi6Ioc0i176OOzcXV3N4I3xap6p6cAoNxuLr/9kDDW
	 QtykfNWkW3X7seP2qwQn7WyEtBqeVUrtd+G87U3DLirEpAwzfBLqgUl542l5ut6Fgm
	 mut/8HkD2XWq3mvsV2ozeKYITaKn5iOoekI75Efw2LzkA/4Ln7TDnUPND2AZdDmNHu
	 e+4oCi4pK8hUUTTkvZbmUeV/zeQWl2f8av4MwXPDV5gTBt4V5MNoPXuinXHT96dAiy
	 abfBNAf5ScZOg/tMs1XTz9sRFj7JlQ//PfJaRXbeUu9rYUE6Ap1jIcFNr87mhAcijr
	 tLbUKB+yJy4Mw==
Message-ID: <sashiko-outbox-269281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] serial: 8250: always disable IRQ during
 UART_BUG_TXEN startup test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anubhav Gupta" <anubhav.gupta@rubrik.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261214-fix-uart-bug-txen-race-v3-1-0817ab67779c@rubrik.com>
References: <20261214-fix-uart-bug-txen-race-v3-1-0817ab67779c@rubrik.com>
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
Date: Mon, 14 Dec 2026 18:44:01 +0000

> From: Anubhav Gupta <anubhav.gupta@rubrik.com>
>=20
> serial8250_initialize() runs serial8250_iir_txen_test() while port->irq
> is already enabled. Because uart_port_lock_irqsave() only disables
> interrupts on the local CPU, enabling UART_IER_THRI during the test can
> fire port->irq on another CPU, where serial8250_default_handle_irq()
> reads UART_IIR before taking port->lock and clears the pending interrupt.
> The test then sees UART_IIR_NO_INT and falsely sets UART_BUG_TXEN.
>=20
> On an Aspeed AST2500 eSPI virtual UART, falsely enabling UART_BUG_TXEN
> causes writes to UART_TX before UART_IIR is read, which can leave the
> edge-triggered IRQ stuck high and hang the serial console at boot.
>=20
> Disable port->irq around the critical section in serial8250_initialize()
> when port->irq is non-zero, matching commit 24b98e8664e1 ("serial: 8250:
> always disable IRQ during THRE test") in serial8250_THRE_test().
>=20
> Tested on a Supermicro X11DPT-B (Aspeed AST2500):
> - Before fix: 146/10,000 false UART_BUG_TXEN flags in cross-CPU probe
>   trials; 21/6,047 boots hit the race (14 hangs, vs. 0/6,026 normal
>   boots).
> - After fix: 0/30,000 false flags in probe trials; 0/10,118 hangs or
>   false flags across warm and cold reboots (7,107 warm, 3,011 cold).
>=20
> Fixes: 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A ports need a help=
ing hand")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anubhav Gupta <anubhav.gupta@rubrik.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-fix-uart-b=
ug-txen-race-v3-1-0817ab67779c@rubrik.com?part=3D1
