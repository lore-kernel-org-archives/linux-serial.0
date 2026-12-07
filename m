Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652933;
	b=khgaf2MHHlvB7V7i50gvtE1X1bnxyQxb/8vdlsctQwUjLe7gapeT1mEszus511ONHC2v
	 cCoWPQC60tXEo0XUICiRqrs08MF7b5qyOGy7YHTzYT19LgUPUx21N4mIFd6RlWlt5e9cF
	 rpFy8XSYBi41W1/RAvdJZqtTkulIe50Cd0qfxNJbef2clsJUPfyJLJL16Pa0iuKGi3xR5
	 h8H0x3ks0u0IGT85rxCxObT60uXmF42bKF2GrzTti4y4QrIKf90vahP5oITqlbuO9GtkI
	 RXVc2aw4iOS+NzA1Tb57FoI2Rg47t2PPJM2ZDiAR2SJWv6Msi6HnHQ8UvoiylP+2jVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kA6Od0fHvOvyidtifsmn+KHLL+dDPlSB+txp3KZIOzE=;
	b=UyJS/OlfK5Nyy5K+4c/7cJtJ8pBkRne6gLx9SQEbmPJICplmmHtL+Kme1ukGlcs+3xG8
	 BT6y+VN1sTGeRcROG2CZoYOB/h1v8zF0Ct7j3kwLmMiqC0B96n+KNKVIMLM91vCK92tYO
	 v0T/YBEZkoIvpShSsgTJrIC8vmDQN0HhNBp94OvPLZ64AmP1lIrNU8/fNXz9fH0JIeu1x
	 F2auvtCYZGdBxZ/eW0nzpCeJlLXezYspeO6ndDdYqqA+/G9xMLPEiyRHgO5F+OjMKQsVl
	 hGIYbtbY6iKvFCrdghMjiCNAUCa4jYNBTZFmDtTDd8h6drVKImGDMBOpgVXYQNVj9tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBqO58v2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5E7606A32D;
	Mon,  7 Dec 2026 14:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBqO58v2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2811F1F0093B;
	Mon,  7 Dec 2026 14:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796652932;
	bh=kA6Od0fHvOvyidtifsmn+KHLL+dDPlSB+txp3KZIOzE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LBqO58v2xn8pWiVMkFGnwf4Hkj1SYUf9UGHhJG3HUM8KmEYzcpaQv366wfD7RFal6
	 pX17ZeOfrl8W8GsWCx47iikmxMwt/Q9TxQ8pgqXI5gIdY7L+3c+kTpwsv6ZD4cxrzl
	 Py6Fk2MEVE++7SriH3jQtneoOoolLsEWCTiQ6YXM=
Date: Mon, 7 Dec 2026 23:15:30 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: au.dang.jx@renesas.com, biju.das.jz@bp.renesas.com,
	geert+renesas@glider.be, jirislaby@kernel.org,
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-serial@vger.kernel.org,
	prabhakar.mahadev-lad.rj@bp.renesas.com, stable@vger.kernel.org,
	thierry.bultel.yh@bp.renesas.com, wsa+renesas@sang-engineering.com
Subject: Re: [PATCH v3 0/4] Fix transmit handling on SCI/RSCI ports
Message-ID: <2026120712-strobe-silent-ce53@gregkh>
References: <20261026-g2ul_sci-v3-0-b3097163edd5@bp.renesas.com>
 <20261207121639.20449-1-diogo.ivo.sx@renesas.com>
 <2026120723-womanless-preorder-da29@gregkh>
 <5b18d542-2fe1-4f8b-a38d-5af86993164a@renesas.com>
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
In-Reply-To: <5b18d542-2fe1-4f8b-a38d-5af86993164a@renesas.com>

On Mon, Dec 07, 2026 at 02:02:01PM +0000, Diogo Ivo wrote:
> On 12/7/2026 12:22 PM, Greg KH wrote:
> > On Mon, Dec 07, 2026 at 12:16:39PM +0000, Diogo Ivo wrote:
> > > Hi Greg,
> > > 
> > > > Hi All,
> > > 
> > > > This series fixes several transmit problems on the SCI (PORT_SCI) and
> > > > RSCI ports of the sh-sci driver, seen on Renesas RZ SoCs:
> > > > 
> > > >   - Patch 1 removes the code that disables TE at the end of a
> > > >     transmission on SCI, which the hardware manual does not describe.
> > > >   - Patch 2 stops the TEI handler from turning the transmitter off
> > > >     while the xmit kfifo still holds data, which could stall or lose
> > > >     output. It also covers the TE handling that patch 1 no longer does
> > > >     in sci_transmit_chars().
> > > >   - Patch 3 skips the software clear of the TDxE flag on SCI, since
> > > >     hardware clears it on a TDR write and the extra clear caused a
> > > >     spurious TXI and a duplicated last character.
> > > >   - Patch 4 forces a TE toggle when restoring SCSCR in the console
> > > >     write path on SCI, so the TXI that restarts an interrupted drain is
> > > >     generated. Without it the RZ/G2UL console can hang during boot.
> > > > 
> > > > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> > > 
> > > I saw that you applied this series to tty-next. However, there is an updated
> > > version of it which can be found here [1]. You may have missed it because the
> > > updated series does not strictly contain the patches in this v3, but rather
> > > adds 3 more with more fixes found in the meantime. This is relevant because
> > > in the updated series [2] we address Sashiko's comments on Patch 2 of this series,
> > > both here and in v4 [3], which were found to be relevant and eliminate bugs
> > > that this version of Patch 2 still has. The updated version of the patch is
> > > here [4].
> > > 
> > > So my question here is what is your preferred approach to solve this? Are
> > > you keen on replacing Patch 2 in tty-next with the updated version found
> > > in [1]?
> > 
> > I can't replace any patch as I can't rewrite history.  So either I
> > revert these, and apply something else, or you send a fixup patch?  Your
> > choice.
> 
> And in any case patches 3, 4 and 7 in v5 [1] should still apply cleanly in
> their current form for you to pick up.
> 
> [1]: https://lore.kernel.org/linux-serial/20261117-g2ul_sci-v5-0-30b58ea18923@renesas.com/

That's obviously not going to work, please send just the needed patches
as a whole series to apply.

thanks,

greg k-h
