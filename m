Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646176;
	b=Vp/l7FfpKC3jDwGBUPsZRcoIY7crHqLtrsYKkOhtDgPPgXzezN780IjjU3w9god15Ekf
	 Q0EDf7tJ11yu5fnxinDK9D5cEfY/Veow2DVaCzFzvVXQEufwYzQu0DB4/69u9oHYDqzRD
	 oBJb7Z5oi8EO2a5aNc0J2d/tupntEwEj9RjhCYdOKr02IwdSfoEwJ3/D6+nSDaz/9mj7P
	 NXVfF5h9vfRE9LLWFlwgh7jGtUMjgw7HtO5cHVsba+iPJcoTMXDRT0PRzEvgfRsvkZBL1
	 cbegpmfGIiEj9wWKB4gJtdtS2IHQAYOY4xYSsP87JMZEvvUt/qnndik1pBc2pqF/Ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rDWme+dEKiGRvdttNDyTWrqBeuOjV4nNr0xy8Mvi9DA=;
	b=jfwoWNl5QmcyfZIpt0beAirpf6J8oZirosYDH2qS+/FWo3Y5ZRIQl/R2Jmc3Ke6sBPrL
	 hsxdW7qNDq2MZ90aWwOGwNHA9mvY9IEofenuxpFs0gQbOxzG+zDkOyJwD7/7T6wKE/vWG
	 H2Dje8HWoMzaXu2gzxuk0w759HohXooNEre3LZ8CKTxiK1KupQrH+l9M/nDsni16ST4RH
	 pBGdy8LmcVk/pbtFp2nmd/940hJPMhxUiBIHbzwHAHuiRdCpTQ4JiUJhHDfqxQx8h7kb5
	 h8nHCStQIpdYdQl+aJ/wd+ST6CIfNkXSC04Cn/f9NAi4NKpkEFXBy5TrupjWdKs514w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ub0JIGZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5AC606A685;
	Mon,  7 Dec 2026 12:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ub0JIGZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F541F00A12;
	Mon,  7 Dec 2026 12:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646176;
	bh=rDWme+dEKiGRvdttNDyTWrqBeuOjV4nNr0xy8Mvi9DA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ub0JIGZB6YUqFbHUoLPKoB+R5X/TQOLaiJkXEPwQfQJN5TJaHfJmF/v31VDgZmbGr
	 HQV9MjNAHxRRt4zc0NLO6SFl8EfRQ6kbrd+9pxh8Gv+q29zAdCiEd03bIeoHiukhHt
	 jHcbaZv+8mn9yu2wmeTGy9fGfNa7wg5uXrQxrPus=
Date: Mon, 7 Dec 2026 21:22:54 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: au.dang.jx@renesas.com, biju.das.jz@bp.renesas.com,
	geert+renesas@glider.be, jirislaby@kernel.org,
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-serial@vger.kernel.org,
	prabhakar.mahadev-lad.rj@bp.renesas.com, stable@vger.kernel.org,
	thierry.bultel.yh@bp.renesas.com, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v3 0/4] Fix transmit handling on SCI/RSCI ports
Message-ID: <2026120723-womanless-preorder-da29@gregkh>
References: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
 <20261207121639.20449-1-diogo.ivo.sx@renesas.com>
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
In-Reply-To: <20261207121639.20449-1-diogo.ivo.sx@renesas.com>

On Mon, Dec 07, 2026 at 12:16:39PM +0000, Diogo Ivo wrote:
> Hi Greg,
> 
> > Hi All,
> 
> > This series fixes several transmit problems on the SCI (PORT_SCI) and
> > RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
> > 
> >  - Patch 1 removes the code that disables TE at the end of a
> >    transmission on SCI, which the hardware manual does not describe.
> >  - Patch 2 stops the TEI handler from turning the transmitter off
> >    while the xmit kfifo still holds data, which could stall or lose
> >    output. It also covers the TE handling that patch 1 no longer does
> >    in sci_transmit_chars().
> >  - Patch 3 skips the software clear of the TDxE flag on SCI, since
> >    hardware clears it on a TDR write and the extra clear caused a
> >    spurious TXI and a duplicated last character.
> >  - Patch 4 forces a TE toggle when restoring SCSCR in the console
> >    write path on SCI, so the TXI that restarts an interrupted drain is
> >    generated. Without it the RZ/G2UL console can hang during boot.
> > 
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> 
> I saw that you applied this series to tty-next. However, there is an updated
> version of it which can be found here [1]. You may have missed it because the
> updated series does not strictly contain the patches in this v3, but rather
> adds 3 more with more fixes found in the meantime. This is relevant because
> in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
> both here and in v4 [3], which were found to be relevant and eliminate bugs
> that this version of Patch 2 still has. The updated version of the patch is
> here [4].
> 
> So my question here is what is your preferred approach to solve this? Are
> you keen on replacing Patch 2 in tty-next with the updated version found
> in [1]?

I can't replace any patch as I can't rewrite history.  So either I
revert these, and apply something else, or you send a fixup patch?  Your
choice.

thanks,

greg k-h
