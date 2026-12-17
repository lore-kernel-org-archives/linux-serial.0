Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535913;
	b=ofadCWa753QBn9ghoD6a/CIPDV+mxrWtkuKevFy4dvcejC0L9gbyNgTnflFjQUZll/ac
	 FtOYtZbMKrk8f/DSHg+IboCzjGgQwiTzSvjIdGn2/LxnYjCd3aReVYJbYNd2T3sivW4Di
	 ikJ2CJL9Z5pV/xz36oGp2MY1+Dx8rmgf0V+DDxAe7J2kUFDm0gyJEkVM2zoRFeReSktLu
	 dcDpbx8yEC7UnDvZ334oF/GfRR125h7C/Io62/jicPKhJa8Gnh62+F/TEbghk8caoihYh
	 TWDNvedyaVMFoP79TvD+REwjGo/eVqTHHqFDJoSESA2bK+EcpxTS5VQvds5va8tG3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535913;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=;
	b=wsTKxc5cI6HDMCqzNvisKE/P+KMC4alJPNAZPosXAI6EJucknPW5ulKILzqNIgoquKt3
	 ImFTnu5TmO/RkyS2vBjY6bTeBHbWzmaIWiT83CIFGTJvFEmDbxXJ4evtHyM6fSi9knYw+
	 RzkVhr5gFdlRPVLpFu0AXMCyc4cd0baI9A8T4KswJhj910OFCoTKkiV23c2X0VDfA6vWJ
	 2wGR9MHRoUdZVe0W0eFNqyOeA3DW5/zhZJwVFaUzAJY4yRCkgcYYF+AiNzQ8m7JcqHyd9
	 ZkU09T/8mcdEkwMD60FZ98tm1jVYL/2pBMfLNZ9f6cnoD0AmbOdso/fEuYIfBHL5iGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=JY8qPHXW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C4ku+sK+;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660C6606A331
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660C6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=JY8qPHXW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C4ku+sK+
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7963613802D5
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 14:31:52 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:31:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797535903;
	 x=1797539503; bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=; b=
	JY8qPHXW4pEcs21ZLd6fQ/yHLLcROi/26zZSh4i6hy9c6gRtb87HyISRjYQpJXrt
	lyRxjR+rPHgJq6NJWv3TXW4budKJzcyEB3jmNlCHzkTXhK39j4wOsYLtQuwIv8sv
	rG6pPoGENHg8cMF+e49fRDGyAE4sDoE8PtqNGrIfSSRmxix1RBfCWITN0XE1Unpx
	ore4P3cE4FKNKwuHk4UFzbrktFYd5bHnv46HzYdyQ372PeOtDe6FA3YbwtOIrWsZ
	7Iq0+k+nDktfk2kpEkTHT2AANRC7bCdTeCbCSTRAqXxOHfXplLrZJcWYc9MWcCEP
	QRyCpeQlOtEtsXIHNzILjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797535903; x=
	1797539503; bh=FNIsbJFXPR17hftTDQn5OkdLfBB9IMxJ7+DYptbaEBk=; b=C
	4ku+sK+aeFBAAa5VlQheaS0Pr+c6mK3yxnM58mweX+VZS77RdefJx+3A3/MFbp5A
	SzbQumKSY/uD03jBnYfM/uQg+R9xCb5yb+xqrooAqyUDWkamEa1vTBvtyxR8s04n
	EJLHclCQSDnvz3yL7flIibstp56WUJ6cVXGhWh/qxrcfIjA3X+8zGc+gQnubMlOh
	Q94TbVAAKrcQnPCOCSYuHl35qLZ+t3jQ6PN2SLbJE100VOmWdhD8shcgXI5G4oMH
	UIW/C2UMUClmyWk38D+NdGGsxTep42yyGlrP0jSNjRN0JST77928u/XOrCVo0pMm
	BQBCNAyWyF6AyovhN8lFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797535903; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gAsKs/hazoyUpMFokV2ruoo1JtYziat2VtyloFMrPLjbaVk
	vfSzSL49gQd7xpRucjmnITxLi0unW/UhV00vHm3Wg3w7rgIkzRv2sIgsSFP5GuSv
	KbibVNw64WQmMjYo1IhP/YuxiKVq4edYLDHKvGBPY+EYo8unIjAP9+VkTQQ+2BvV
	Zw3pMu15ClgWUuhfcVOtScuB83Qw8BR45Yfinaz/X3rXRWJUeUn4nETelHug5FD3
	Vjg77/EVCnVT54VBvQQzagqWC5AVig6s3+5BOkdzZ9kGGcjI9KWymOTqI/zhbWA5
	pN7hKMqrGYRU2gS/LHa1ueO/02cdB78o+c24lEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JC2PZZ+6eBabiSdICATNVRWdZTj29AbroZ/WRDTJPNw=:MJ/G1AjKkoQne2YqY5D3nOQMbPBjZ+A3i5gjvzRdIPA=;
X-ME-Sender: <xms:mzgka8sRyXVfdch_rjfsWqfhjEZJyoGpqEl31mfXaRlvXsfYCtNhqA>
    <xme:mzgka0TJSxnNtJjUs8630zo_Dpdp0mq_EjG4r7uIq0Wy19cbaS2CapivK2GV6BBIA
    s-UEOnNsdv2yh1n92ZTn1RWJtp0H5KaGJ2cXs-_Mzfb9vz7upf4BSMe>
X-ME-Proxy-Cause: dmFkZTFI/GhbATirCVo/5ozkEE3rCyHV/0zyEGK9ajPwkjyo09wPEnzJmNnEVVrNL9M/bJ
    tyQQz0nYE6iSWossgU7LQ1ZMQg3viSf0txC+s7/e1eW19fzwPTTOrWn7dlFDm7IOBP1hrI
    z192m5xvljz49n0SF6R2VpaHEBOxi0Rh2xZezYCeJSpnAUwmaWe+0hZNoR4Vry6GS4/7CE
    HnCpDwlG26cMXpKJj65Rj4H4REKsXALdHnkLgXLUE2Vsr4QbSRgh+BNWzL/5ptH4rJrdO+
    2xow3UoS9cw37Cjd5uBjw+KbvXLqS7L1zssPDZAxS6ABK2DK0GkXHEnaB8t/lkcs5u5/pQ
    HChOdCq+l3Q+mmCDglPw/Juo2MHgktWYy0CEJNE00Q3ixfU1/h9xIRX4bbpts/mAlhMXy/
    YVYIlh3lH3/9iothVWg14HfdznjuXPI6FyPyQ8sZ7rh9iK955lyJitmQAdolq15IQL74AB
    d2FH110s/JZK40OSmJeCapiynIaY7uYGpKbR2iBTjvEIxRhe5XYC53e7c7Z8GNvbljqWkV
    qK6fGOhshl+d2Ket/o62A96OZdcPo5GHjllZso61KwApo9zH613f5PibFf0FwZU/aBdw3e
    UGuaYhvQ+/EcYmlM1HPasUhOma4lZca90xcrrv2Tu8gq0mvHPvNJDsd0YrXw
X-ME-Proxy: <xmx:nTgka8PEOoll1bBvmTpAOFTVmBGy3X-_MM5yByHUuDPQDpy_SfPPzg>
    <xmx:nTgka_TCEmYJKLSUWmsut5uuj__ZxzzUUbrIG_VQ2hqPQ4wJ3n0lZg>
    <xmx:nTgka07cCVyXf5u9iouTWzRjMXrYcr_3J3KLgAGc3dA9ujDT76T1AA>
    <xmx:nTgkax2gTRHyriXOOKQ4Na1xFk3OiYl0rNs1slgIWYr2wqy2C9LFGQ>
    <xmx:nzgka7nfWAu3MwmMTqHzZ4xM5BU9osFEy6J7ANfFDG6sSZQhgSiGnBo9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 54C1AF8009C; Thu, 17 Dec 2026 14:31:39 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AePQ7Ci0Wp-Z
Date: Thu, 17 Dec 2026 20:31:18 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP
 layout
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> The RZ/T2H register layout is checked in several places to select the
> MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the dummy-read
> delay). RZ/T2N uses the same MSTPCR access scheme, so these checks need
> to cover more than one layout.
>
> Add cpg_is_rzt_layout() and use it instead of open-coding
> "reg_layout == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for
> RZ/T2N support, with no functional change.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

But I doubt you really need this, as mstpcr_for_rzt2h[] and
mstpcr_for_rzt2n[] are basically the same, with different unused gaps.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
