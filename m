Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711151;
	b=tLGYuf+qdjSkiTbEKL9sPSBfJ5Cc9Epy9vB/b6YRJLX6GavxmK75VnOzTIZ+GH5lr8A9
	 cVQokWuVqcMEGSC2LYs64BfmZgKMCHKAM1QciVBzjjFdMut3x7iT90TKkNpJJSZxRfTov
	 9saEsvUATbpdqYF/kvT2KJKdzXT1yKSKSRPDfa7hroRORIeDMakNM2yRg3Fu9ZrV9cFMA
	 bjq04BHpNyqVeVE68VcXqgleJCLZ+vueVtZBIUOVpOuNIC7z2vvuUbGXhh3RSSbpuGwod
	 dX/EOPipKB+RCX/vWkDrgqiFHBNG4EmKCZGTfLACouJCgrygqktILfC8+rRCZ3LrrMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XtH/Olj0ue4/DV5eFoVfewkZEDhiJhg8tsPEZcKuHLQ=;
	b=5SkReuTsRdlkDXc6nuaMlP+RXGQ1VJtb7UrQ3zpG628AnwBqDcdC1dH4+FoC5b4mEGDu
	 YjyT83ptxnGdkUCHxGTgaH2mu7h/IqwkaaqCL5rlYRbHgEFIaB6Pm65wmvn2KFicImkwu
	 fb04QIaKwLA+g0HGVDVOr8tX7Oun8yR/nh0BfY0GDQDH7xIFH04Jf0HBSD0ZwVyQDbi5M
	 XJq1dxLjxFbHX3a0lfmI280FSBUkBoDsFIwZ15zGKfgSFwN9emXelBChHwLvNNZBnA+LU
	 mCN141Thtcmkg1CmLHaeUhaBJ+inihZAgHgZouHOMpLL4RlfIm7y0bvlV+t30nqvPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZtR3krP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE100606A685
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 09:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZtR3krP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F171F000DB;
	Thu, 31 Dec 2026 09:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711150;
	bh=XtH/Olj0ue4/DV5eFoVfewkZEDhiJhg8tsPEZcKuHLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mZtR3krPKXQAUy76aJ6fSMLfXehKv4/LHWaNSoAAQyvyUL4NYz7AcMyqyVLf50M4R
	 YuczreOBj+mtrJwHKEfr7rwHXDR4qaGSGHisTwoWDv7O7rRoIt2J1OzdOuldDFebbo
	 ZyvseW00r8d7TQnYXJv2WixSuz19vZuUaOLm2clchquo4t9jAcOa2nsgvwsHc4pKuW
	 zHja/+TSCNiA61+/Y25I58csa73iBYpZGmefwDPEI++q7W8Hg21wjnwFoK+zSqygZR
	 vZLMACsKIkduSaAZj4xEthNDp+84hWcXl6sHkvbeueT2hB08emD+YX1svtcsw7T5If
	 bEYT8hqH3b0Mw==
Message-ID: <sashiko-outbox-293830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] serial: 8250: hold hash_mutex across IRQ chain link and
 unlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261231095153.2933343-1-junlin_0118@163.com>
References: <20261231095153.2933343-1-junlin_0118@163.com>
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
Date: Thu, 31 Dec 2026 09:59:10 +0000

> serial_link_irq_chain() acquires hash_mutex only inside
> serial_get_or_create_irq_info(), releases it, and then manipulates
> i->head, calls request_irq(), and on failure invokes serial_do_unlink()
> without holding hash_mutex. In addition, serial_do_unlink() checks
> i->head =3D=3D NULL after releasing i->lock before calling hlist_del() and
> kfree(i).
>=20
> When two ports share an IRQ and one fails request_irq() while another
> links or unlinks concurrently, serial_do_unlink() can corrupt irq_lists
> via an unlocked hlist_del() and free struct irq_info while the peer
> still holds a raw pointer to it, leading to a use-after-free. A peer can
> also observe i->head !=3D NULL and return 0 without registering an IRQ
> handler before the first port fails request_irq() and unlinks.
>=20
> Hold hash_mutex across all of serial_link_irq_chain(), assert that it is
> held in serial_get_or_create_irq_info() and serial_do_unlink(), and
> capture whether the list became empty while holding i->lock before
> unlinking and freeing i. serial_unlink_irq_chain() already holds
> hash_mutex across free_irq() and serial_do_unlink().
>=20
> Found by LLM-assisted static analysis.
> Compile-tested only on x86_64; not tested on real hardware.
>=20
> Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231095153.2933=
343-1-junlin_0118@163.com?part=3D1
