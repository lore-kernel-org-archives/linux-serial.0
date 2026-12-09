Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799126;
	b=Y47W9cQkWIQgDjRR9NDuSN0LiFCuxGVI677xYW4c9ltLOkx1T+lieDuLL6uUB57idGAT
	 meWE0eMIEwp0kC63WhIWGy3RbUIEfU2WYBgldPSj5spjq6BoyQLxkWp+GJviW7YmCjTpD
	 OdCLgR4cWluCqNumeeD+sDAcCg+qKM6I0bo9SeCXxQrEUsZkPT/E9G8GlmXtCCY9s6Czn
	 3KK+XnWIw/TXHd+uYw4AU4obT9+XLEEJeeA4CT5XzIr2JS4duklfhA59d/CvCp4fytwLC
	 /yXVBfj/OYXBKxtb3aFP/4BI8WelTlxudJpEhsNLcoc2UgKgqcyyCqth4FZoLicB/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wLdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=;
	b=LPcMhyEASgJ/xarsF9Lls9d87iCYbeKvA/Y+/QF7ta89LQFFr6WPwdbaaSFv2Ud456ah
	 MLm64K0+3F4qUP6i1fOEvY5a0UfaNAYOvLZI2JM6yL3JnEo7sijwQKO/AHnQQwRuW+bLh
	 BIc1rcFy595bifkoaj4G6Lo+xU0ulQ+t7XU0EOADPYqrFN1l5gSaboTZeGdhs0cjQfrQm
	 KqRPiENYXPV5ZLylQMjeUJbFcTt6YAN6rlX5lUTeAoR7DH5tmo47PR6Z/1P4ZYTd4aRTr
	 RoOMIW8gs7QpZRFfABlVpONnKesziBygrDjgob/Dt5fkdo/LC6YMly8daqhurBy6BfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=e89OhKh3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="R7JW/QUz";
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3361606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 06:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3361606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=e89OhKh3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=R7JW/QUz
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 26C607A028F
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 01:52:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 01:52:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796799124;
	 x=1796885524; bh=wLdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=; b=
	e89OhKh369irooLQaiQmxJZghVeXA2cQjUMqGkJ2VmsZxzH4usIwxP5eT8Ov9NKn
	doil28KmvnW/MB4cGHhSez7l33XOMnyuc51iy3eyyyJ6+CtylyvGvPdk5HhpRkw7
	VyIcQwl7QLONYd7CGBpKMGg0x+CYMNd+vmW2SgCDNBrCy1XwVAF4E8dL3LejE+Rl
	QSQRCbXPYhYdlmpTHc49fPe6LyB/wxUmswlYID/BQQQfWrrRmcw+9tAXBKOd4c51
	TLp4g99h2QhQUB0okddnr7BKO+XpK19++4Fa16y4ypBKYkLFde2cJr74zZ1uwzDR
	Y1HYtR1vc7znPPFVYUaHWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796799124; x=1796885524; bh=w
	LdReaNv8w2wlb6DQEzaFqQP+lnabyk9Zu3pTU6LnIY=; b=R7JW/QUzQM5jNZ51Q
	WWgagCrnVRb4z8Ad0/AM92dSIisGKv++bA8yEHCIOuhBzuS9Iar/iCIBXLLoLtNF
	iSJS8piDkvingNU6a2rAVj2vh6pXMP02TiG68pvrbEh+nesKQJwRrTBQPS81KfEf
	yax5E6wAVBiVdTY4kbfL2b/pwF2MkHD9HBEX+w9c3zpWeUv9jsdibF49DbEdk0kU
	5qUMiCRMZK8oYh47+nZg0psVObPdS6w+IUL2zLEtznY/JRzu1Cvf/RRBODtgpJB2
	XFX5MKC+NdEaE6PAfWscPH2SKUB9fngWkEc04fnVwfumE/xXagA0K8EwtFpnj9u5
	jSsVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796799124; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:GSQOqjo5OtElY3Q/ENs6rr6QecQuWtlC+yNPQpGMhifDD0L
	WZJEvHISaywA/xDSFIsZy2qNHsCgq1zzu43ZuSqkG4sbTkLDwSGUejN1mTNpvvOc
	/iKbuOccN1PKAI57Rdflpy94hYZzK0lFLG25QhSoGDWwV09b1tWDX6J+IJSKONnZ
	pI1sUUNrkpvmsyqZMhhblS+TvKp5i+yBYNkjuednxV3nObGWyFabkdxrGSuy6YaO
	gNn6FBfq3riqWzbwBXkmB0MDo9GzTg/uPLAQrcwjCX5zlcNreG8LjfgKTgjfzRBI
	48yl2a5+cBmKxioz7MHE/xCYQHtmmImmfxMdGkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-disposition,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to;
Message-Instance: m=1; h=sha256:yD8p59EjasqLqQyZTkACmSBAdB4n2lZZjtJnjnmeM4w=:wnFXP+34AVCeWztH39TIAgQ4Y3eFS0U9pUNQnf/A1eA=;
X-ME-Sender: <xms:k_oYayOBPoxdskTlD2pkecgeeox-qoMaB6yH_0FXf1p--vjs9Mktwg>
    <xme:k_oYa7cVou8747h6r8t3OYrZrtbpcc5s4MDdcINkE90KSXLtlpOq9EwVKckobJ14k
    luCRW7sY4PpbU9jg6uATpoFyGcz46_uiApkzVN0hy3lhimKjks>
X-ME-Received: <xmr:k_oYa2NGX6TcUVemmC-4KK6iNJRltJJOPYvY7AoFporN_X_X_IhiV78Wz2nXsJPtFxL8kD5i3iI2BEhR3AZz9KFQRg>
X-ME-Proxy-Cause: dmFkZTFdhOlXbmZ89wV6YnPb/2BTWCfSvSqUXksx1ohcfXtBVuNC7T2VslQTXkcTzdJRSr
    RQzCOrH5tSS4KVqyhGCMdiuaOHTw2WwMFroY/J4igfWpSe8zEZYSGS7is9EdwTSBsjnmph
    m8SNT4b3vuYfxlggperwXnya/n0hzNrBW+Q86eED8JMVLda2SAszvOCDOvFZcD+FcYoEFJ
    Qg83KajoY5obc7EQYKgx6Q0yuSv2CBcNjzw08+rEsbP3KzRa/YZgcyaxfoBZJ/j2H90qX6
    3pYae7Me7XP5v+K56lfkdB5yjMlUZK68E/5fgUpqeQYNItf8IxIrOYOwkJO35HSwdCvBPK
    Yn7Tne3bEt6EDoiEJJfjx0n0pFesOquYdaw+DFVp0tJVCgVXqyM3/LJJsNBYB0SB0YKnYo
    mdnFOv9x/i7SgYxHhJUOtGeZKVIWMNafocQnIwSYAZlyGQQQQmyPCacBm0bcw2Mwo0gIwa
    +ONkijVMHJCQRga4X2TYQzOd7UeE/jZrTFZULf1x3buB7LGUgHcNK+uH2nLQ19ytHOju2P
    RahD7/kN3WuLrEXz+BAPZD6kDZ88FxK8xWvHlsplSiLQ5vNOb4rI8pHsjOJgPnZ8AX6bly
    iITIKs/RRo3Dm5xJmHN7g4MHY2xDnYzb03JacNitmRdhATsV8brku7gEj6YQ
X-ME-Proxy: <xmx:k_oYa1axfm4C7sGgmP2JyFJ5JE8hSmeTOvoJM9HHI88eexRjuwr3Qg>
    <xmx:k_oYaysJS8PnXB0WumO7zDRWkq1d8pm9_eYX04PE7uu2Eu9A-_SVxg>
    <xmx:k_oYa0rgC2Us-OrgWTYtdeajBSApL5iqyLuCutwDvyBvVN0phRscWA>
    <xmx:k_oYayR0gJmn4bbZgEJLiu2XGti150S_mI4Ma-OuWpfz0jIa3zLHJQ>
    <xmx:lPoYa3c_qdKDfIngT5rRMHYfABBh1cck7bRI3VM4_7sjjivsbTY8S_6x>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 01:52:02 -0500 (EST)
Date: Wed, 9 Dec 2026 15:51:59 +0900
From: Greg KH <greg@kroah.com>
To: Nicolas Schier <nsc@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	Sasha Levin <sashal@kernel.org>, Mark Brown <broonie@kernel.org>,
	ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <2026120938-crease-earful-1602@gregkh>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
 <axg1EsXcg5uv1Cud@monoceros>
 <axhXwbxl2zFsK0yj@levanger>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axhXwbxl2zFsK0yj@levanger>

On Tue, Dec 08, 2026 at 08:17:21PM +0100, Nicolas Schier wrote:
> On Tue, Dec 08, 2026 at 05:51:36PM +0100, Uwe Kleine-König wrote:
> > On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> > > On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > > > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > > > thanks!
> > > 
> > > Sorry, I should have said: it won't apply to tty, Uwe is right. The
> > > list of device-id includes in scripts/mod only exists in the kbuild
> > > tree. tty still has the mod_devicetable.h catch-all there and builds
> > > fine by itself.
> > > 
> > > It's only needed once the two trees meet, so it has to be a fixup in
> > > Mark's merge, and a note to Linus in whichever of the two pull requests
> > > goes in second.
> > 
> > Alternatively if one of the two commits is considered stable (or can be
> > made stable) that one can be merged into the other tree to reduce the
> > burden on Linus and the one creating the PR description because then git
> > gets it right by its usual magic.
> 
> Thanks for the suggestion!
> 
> 
> Greg, I pushed tag
> 
>   kbuild-mod-devicetable-deprecation-cont-7.5
> 
> to
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
> 
> which could be merged into your tree and then Sasha's fix can be
> applied.
> 
> 
> Otherwise, if you can provide something stable from the tty tree, I can
> happily pre-merge this into kbuild for v7.5 instead.  I think that would
> be even cleaner than using the kbuild tag mentioned above, as we should
> get better bisecting compatibility.

Very cool, I've taken this in my tty tree now, along with Sasha's fix,
so all should be good going forward.

thanks,

greg k-h
