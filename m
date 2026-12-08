Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690426;
	b=w1O4EHyMT42Nl/1UXVy0POccoB0to/Mj7L+Xf7mG5UyUC2AdINLvmch2lTEKtQvsj/54
	 b3n8ko1CyjXi+VnOJCGaEb2pFdezRoXUaWwzdHTIvNAei9oXBddTs5Oa5uBmmmjGOO9/Z
	 Z5i5ARVQG/DCE9ePTcfWaLy8eZxIsuKJ3/CSO/No5avNXKk0XqmACT1FqB09O/Wl8sT0V
	 duFCNZ0Pikro6t96kklchdoTUfOtpAibGjMYSkQa3YcXeBEEfrt2+GvEvWb67SBwVdRjK
	 KNHOTjuukDD6XX7v+4nJl8Dw17vY8AAJzTBTQ6T+XwZxvkUzpz141LFdSRlF5CRTayA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690426;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iErYeBgwPPaWQ+YGzkXXJpgIil/OOgfL5oau0EnXHi0=;
	b=FGWI+3zgOXlff++7tuD12tOfQ7bbrkjXPXvUTJ52Q4/hin+R2ri5qz0ALn2tPIKnBYqE
	 yZb/6/gypOtCnFJI0J6a5NsEgB4ft64ri6VJL5Hw2sBxGvzZbpBh2Ed8SsDxxxOzHF2hJ
	 UJpMPYZnDDkhNgY6aZk1b8etbPfC5rluWVunrDAhiXtagZ783HmAv4VSl2GWlPGhZXjft
	 xwG0nxZw9mjSZYUkmZVcpktWNNhfwitQXHDo4KhF/SD/VhvAHfqnYqJOTk4D7wjV7PeDc
	 HqCuaUOV2BRmq+/pdSo2xJCB3Pk+mtQyuH8/NJ6I72o8hujXhk8sEPuwS6T9lMqloNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=NDHszGqB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WJ5grBW+;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EB6606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 00:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EB6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=NDHszGqB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WJ5grBW+
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id F24821400111
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 19:40:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 19:40:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796690424; x=1796776824; bh=iErYeBgwPP
	aWQ+YGzkXXJpgIil/OOgfL5oau0EnXHi0=; b=NDHszGqBeUDWwduRYamijFtSoC
	YdAJNAWMQUz2+hQxW9qqFf3v+jnSQeNzIJxQJ8h4A/gUz3PVxqIOYiJ/bdwnI/Tl
	r60e7D/dZGjYqkF4RUIMSVaReA4gjFv/WP1HdmuY+OFVdrMG6dOi6PPU171p+cNn
	SsESYZWL+IPP9+SLQWUR45lkoMydQkSCKfZM0/etk3/Fdbpxc1iU1RnyEahqm00r
	U/Ba8f5SYHZm+II0NP4dZpDSrMA3zGDznNqeux6LaDjlJgErvw5s4L3WhdGaQTVH
	DN3HQZGn/N1vx9tVvNab1k2cB7g5xmvVEb0feDspBgG/3wu4rgPU8HknU+8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796690424; x=1796776824; bh=iErYeBgwPPaWQ+YGzkXXJpgIil/OOgfL5oa
	u0EnXHi0=; b=WJ5grBW+fcVmUibqTlqc1GyktfMDELN4GB9rcInoeq7FzYKF2XO
	k99lkZP1q0jSbkLogoJb13dgRTpTvuwk0SzWwZuUDdqBtWje/B0cDTQOKLQqmYyw
	ZYXylxTPhJDGfzTQWj3TwG2rzWMsFcjEVv6I4WGf28dfqFSwZXfrccoyacg02rvu
	KTAruhLenE3SQo8MIaNm+JKXKnqAynHvnT/QNtgrLj927bvQIeY6HZYZiuvt12gE
	j6kOUpz9BYrupCXx8khMVAzbTOzfbxixukK8GNsfz18d0YgKq3jbycRnwtXwkhSi
	DVKR/XaOj5w2bOJ0tcw1Xe2MN1j3Fd+rQxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796690424; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ozXqmV+7TE8moSmwTa28BdrGewAAOTIA4zwTpSbJCeVp6b9
	Qb2rHteBRTYAAjiaMwQotLuMhjNeHB9SwKoT5aHuVJli0SIG9X2ufmpNHk2FAyKG
	jrwIfCdGvpo7k9746RVxkfOb8rjgEdrefmWObExyytRok5tmGPogyBk5DgfkjXUI
	jVTBSnmtot75gFbxfCHgBx2Gbz0ZLNMbQewMfVBit19fFPZzOlY7CsBJvpJar+y0
	KY1s5PPGA3nFgqJAFbaJxsD3AU5HIBMN24geuyxqzdCvMmvZij2TV/E0pxGLqPrc
	jjYhBzGBRe57eIqPt0y5/oEa82JxCdeuGbnnQwg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IkV44uoBybUI9acyck2sET7Ahmp5JRoz8APw2I/7F3E=:0DeSyO1Ydkp2CQZvgTxoJTujli94zhoZ6MrCNRxxSDM=;
X-ME-Sender: <xms:-FEXa-qFPya8EiXqmoQoYZuuzttiNba-9_c3nf2ScglK_PRiojcFBw>
    <xme:-FEXa9_x5VhD5OuJdv8m9gnt5WaqeRjInS2Qa7PtNfwcGHjyfOJMuAwJzkAmub_Z9
    gLjVeWU-COxvYfk8dhNJ-zhx_PUMzQWY1RQRHCt75NgnhLwtZM>
X-ME-Received: <xmr:-FEXa31a-WeQRmmAzBzGWoOGQNsklEjZhr4rwvQfqlYN3l3KB6FYYoJO-hFGvHHSy6uenwp-uO4FW0NvkfpJooT82g>
X-ME-Proxy-Cause: dmFkZTEcfWUVx77iLvu4eDS5fnDbwdYKuaxAqRmP8kOJw5M51yaiLz/bMdwcQzcpQxwdNp
    KsI3eRc/Pd12GOBVOapX2sDmgB+nKxBMtYGS7630o8He+FGED9m0FyXMfZsior/8DH+yLk
    58ZWeY4+h8+T4ef/oRzdu+Ed70y5DzX344pkU1OlQpyPAI9NpHuEHyIkn8Xg306rUIm00n
    ALlqrrqDxx1la/ZNnI3I9e/Rc1UqX7s9+LuXz4rwUNTk81NPNMXOt9F9lKDAikfNRj1bIr
    A/V21iMUhTsc573OUzzPkPnt111SCGoUDD8khDMkanhjMOa+jdAHgYFhE9PkJfba8cYhKC
    OVezz3LLuMYm/UzQIk3D8R7mDA+h45F1zxsxfx4h8khFNmbBaTUC/gxnCn4lImQSarUaga
    Hcz4DvFgV1DjU7SA64YWSVUffot/rUsUKCZ8DHE39IFmssktky3Qxq+KWJyrLmjHmh4NVz
    F/yoKqDfgCDZDi/v/2N98TLUvp9RGtRicq1chl/KnRHj3BiJPmkL7dwFGUoq9vQVqo60fM
    rBxaSxJpGzqAyO2tFa0whAAI8skjdpoTy0ZULE9b3A4VVt6VKwXQeYxsR2goskgdCayLAp
    J8/+Gxjm4WEZcBAI4mKVGLvT1A5Iiix6GOb3kpEMULo3bdry0P0/teZ+eC1Q
X-ME-Proxy: <xmx:-FEXawl9b8hZYNh8MSd8Jv1tmuqyOJUgvuKsk7u3i67MLicWygswyw>
    <xmx:-FEXa03wP9oggDvcjckyxhQAgPj5xv-U6t_gU2X2KF79huEJExy8QA>
    <xmx:-FEXa_hFh8e41J91LVu0UHxjV0MJChgUUVM0nivHpMTZjcp4QxWtrw>
    <xmx:-FEXayXe0-IoGFNOoDf-WT34jOkIntKt4YYrgOKJG0YEULJBA1KQlg>
    <xmx:-FEXa6MMffIzO-W_Y5v-9xzO4r9g-g2dcvK90FkmffJGhFPkhoRQv8Dq>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 19:40:23 -0500 (EST)
Date: Tue, 8 Dec 2026 09:40:19 +0900
From: Greg KH <greg@kroah.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-serial@vger.kernel.org, linux-kbuild@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <2026120839-debunk-ducktail-ce82@gregkh>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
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
In-Reply-To: <20261207205946.962696-1-sashal@kernel.org>

On Mon, Dec 07, 2026 at 03:59:46PM -0500, Sasha Levin wrote:
> On Mon, Dec 07, 2026 at 05:07:05PM +0000, Mark Brown wrote:
> > Caused by commit
> >
> >    d3b245616fff4 (serdev: handle devices without an ACPI or device tree node)
> >
> > I have used the tree from next-20261204 instead.
> 
> This is a semantic conflict with the kbuild tree. Since 3727d0f61858
> ("devicetable-offsets: Include the needed device-id headers instead of
> the catch-all") and the matching file2alias change, scripts/mod lists
> the device-id headers one by one, and the new serdev.h isn't on the
> list.
> 
> Adding it in the merge fixes arm64 allnoconfig here:
> 
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> 
> diff --git a/scripts/mod/devicetable-offsets.c b/scripts/mod/devicetable-offsets.c
> index 1ff2fdac71eb3..8aa00a2cd32ed 100644
> --- a/scripts/mod/devicetable-offsets.c
> +++ b/scripts/mod/devicetable-offsets.c
> @@ -43,6 +43,7 @@
>  #include <linux/device-id/scmi.h>
>  #include <linux/device-id/sdio.h>
>  #include <linux/device-id/sdw.h>
> +#include <linux/device-id/serdev.h>
>  #include <linux/device-id/serio.h>
>  #include <linux/device-id/slim.h>
>  #include <linux/device-id/spi.h>
> diff --git a/scripts/mod/file2alias.c b/scripts/mod/file2alias.c
> index 0f1c93e8cfe80..fbebd441f275a 100644
> --- a/scripts/mod/file2alias.c
> +++ b/scripts/mod/file2alias.c
> @@ -162,6 +162,7 @@ typedef struct {
>  #include "../../include/linux/device-id/scmi.h"
>  #include "../../include/linux/device-id/sdio.h"
>  #include "../../include/linux/device-id/sdw.h"
> +#include "../../include/linux/device-id/serdev.h"
>  #include "../../include/linux/device-id/serio.h"
>  #include "../../include/linux/device-id/slim.h"
>  #include "../../include/linux/device-id/spi.h"

So I shoudl apply this to the tty tree, right?  Let me go do that,
thanks!

greg k-h
