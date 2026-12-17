Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535959;
	b=1KG5VBas04aNautAlnjdAYrasOrA7dtKCckUW9NLkFRB8ezsZycnYtsXP4nuZIQxbYhX
	 39nrhasDBPyHKov5Q2oQVn+qZ1Sgaiw85EuVoojuF8LolDu0ZtflSdWddNB7F5ZXChFf7
	 uvI9azo8WkOrdVfmkO93c1yxm9e2RmW2Q1bV0B/lNpjydUZURNunA+w2f0MejMcJjHNEv
	 go4YYR1lsnL3UE9esROzkjue8xTZ8Ig5Bb+0o2Amy67jzBig5xn7pmu3SdEhCLIWuQX9p
	 KSZKLPM1t2V3Yqb41n8319hZ7V5+lHOitBhnM18wd3GXyYZVBFjkCM//MC3jWqORiVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535959;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=jIMQcN7amSdJUa6sWKKZeG2Cv0kxqoGsVIeb5kC0s00=;
	b=tiOdqQKjqW2F7d2P2g/4Tv5gLYac3itBVtdbiWzmpbVPM2sRagfXR8D+NzX8l6Tn9emO
	 At7l87C4X3RDWxzFKs5EBwEGPqKZJlYFwqMv62Iw5h1Yzr9Rz9GCQ5t8w8w0W2Su4t/ve
	 hSVARSX3sZNKjdsTSTBGsD+1fAMn8SBJOIjcO6sh7M6sZXpp9NwMOvQZP/CcJ1tCYWIlt
	 fBFk1dioOHi7/C4paEXwuIxIRD3Y4JVAqmEvWmBxUPeqDmzqNshUf1jnUgJGU6TqLZd0r
	 NU6nzcDPVvThYA42plWzDdMqepb4CDntT4yO6qA8BjmKY6+S47vEOMqOgdVdigpHq9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HYv2rZ3I;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dA0ZNGEF;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE602606A333
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE602606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HYv2rZ3I;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dA0ZNGEF
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B7F321380430
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 14:32:37 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:32:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797535950;
	 x=1797539550; bh=jIMQcN7amSdJUa6sWKKZeG2Cv0kxqoGsVIeb5kC0s00=; b=
	HYv2rZ3IxGyb4YUSy4JwSYl9VwVPcW8UGGnQ2rmZE0H80D9l5YNGCTPShlFyTZm2
	Gc+lOSzVokG6UuQEEsKJc0F7BYvJQaHy6x2ExONqMOhVXtJaodBzIBiLPBBLco0t
	Itim5wntsams4c5ymfYE0ceMYaWxSaPmgD6Tf0Zyv9rCno481fRFLERIC3y/HAvZ
	bRC7HoNiK/SYjO/B/mn4jTIsrqUA/ajcqAeAqLZ3LiwQbT1mhygaqTdBUilBkoF0
	+JkkwyeT/liGfHiaLDEOKESMbmFbSiyNHFj93DvTrvDf8pELhaYwn1GGQKdqDa8v
	RAuNWIgMVIOy+B44qvdSWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797535950; x=
	1797539550; bh=jIMQcN7amSdJUa6sWKKZeG2Cv0kxqoGsVIeb5kC0s00=; b=d
	A0ZNGEFAU0Km77SZX82UiUNo4f1eynPkKAPjaMjTJLlt6v/EIVtvEkVoaO4MGzjj
	BTfXqU6g/sHyiOLYBwXeMbftkeTKOgnj49lRoLe9xmp8Bxl/lxD+nAI1yn9494/u
	XIXFIiwyIJSS9L0jZ7SgXJzbl7OmZUhX0BnVM1eD+kWiSwr4hspGu9+7NIwUzOo9
	HnUXcSKJRQ3v5Q2kGThx/RQNRtsnXy1qldNRhk9NbxuDzOls4L5XwFs5fhiHr8PF
	o1HU86xvyZFok170ghyCTR67Sq8mPYP+Oa8l0L/7mVGmeQtwirr0lK7siud5Uvxw
	dwQpe5MRYBDca6GwrcScQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797535950; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:WrwBbPao8ubjARv/Wycz2EydqLSLFr/TJ+YYg0e/FprIGMl
	iCbF50fEKrmAUYVf0mB6boOhGOxHT0IImtqUtsPZYsAk5DmmPOvogT/xBPcP7H0p
	LSOgSaRzrqDl+8jhxWYxFa+cpgRtE9COEMltiE46GggtsOZTgzehhpuHUz1XCa4J
	gyaS5Q9tWuied75cSvCVkmJDEtut+zA+qUj238UjDMxmQ6mpsViZMm4xaYC0lteG
	pKUOiHiMSnRA6DtJ92h6mNi9lP+rjH0A2wl0Z40atzWFo+aQWcJpA/br1K+1bS6U
	Hi8/kAmqc0tuXi8HA3+bJGmDWShhe4YiKxcJAyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZB7zr+pxszIzL/DHRPkn9OVQtPPW7ckj/y93Vy6Mx7U=:uZIy03XbTcF5Rh52rV/QQWTUo6066fQVhh0jhzlRzDs=;
X-ME-Sender: <xms:yjgkaxbPy9Dm8ZpF_mFejxfTLGomVAgoIwL8zq9whvRnE9a_GmiQIA>
    <xme:yjgkazPEq9o-tNq-V1zvVsQmqEQSLZnGoCBCyyjwDshhF402-b3ZZV9t_P8CEeS4v
    gsA0jJwGCrxc6LI13AQfze622aCcw0KyPtS8rGTSuaCP9mhxCJNCxZQ>
X-ME-Proxy-Cause: dmFkZTGT48BJOjOpTu9UwIU40gXIN6nGEkg+b3C3Ne/reFTWE65RsZkag/su1WCXkYkjB3
    hfVnx2NPTSl+7oGNZyTNTvlYW39jPlbFUwmGQfsGauWEcBw5mN88WKvA2tMXJq6RM9sOAl
    hH624Fng6FkPCRbNtSm4OV5XMfXD+s0ugG+6u6cckGFtSczp7p7lxYi6NNU49csaMT+/C7
    Z80Rsclq6RiqfIFveEikrpkjmaFIw/40duBxvptRtqXOCNuBQlTYftqdjQy3vc8GYISUKL
    OnRafc1mwvK6eCejZogYjOsAfdpNJOCbdP6KSSj26KzyGIANPhDUn1LxtKuKoyBrBrCBBg
    XItm6/81EvgS8HUpzgfDhxjpLosccC7dzwE844PujuCqFnPzIocOREK3kijYbLSUobtHo/
    LYhnA/po9cIs080iEWG0Ff9taMd2pvUEPtv+AZ1SFVs4YmaME98gHsaQYpiWiXJZIE3rEe
    hyavsuWkGY86L/5+hWUkQcp285EocUYOeELBEd4sR9fEPzFr0KIghP2XYVjas491I6rvGP
    iTlixX37/qeTRNlJhMAxmn2f+EgOJa9olUOL6eD7fVGEX8sxHxrioEq+r1BNecE7lXckOS
    ZqVpcGnl9ZHhnXaF3b20rmXsEnW/b9+PlsYuIEdvZUFxjUa7ztiif4woD+fg
X-ME-Proxy: <xmx:zDgka5ZLtVayDOQXsN7E8wQW2y9YZ7vG0_ulVrnxh-EBeZ5PZFGevw>
    <xmx:zDgka8u84zwA5djQ9k7AmEkSN3rQ7BmSiof-4IuhGX-MdTC9D5d7dg>
    <xmx:zDgka9lmr1dq4tfi0mLpaW-hNZzseEiO9AnnH4PgE9CxZEldz1gL6w>
    <xmx:zDgka0x_ZjOA7ZGP0I898r5AXqU2F1hQHWrce9KfPU3GyIaSsmKbhQ>
    <xmx:zjgkazxUsnFGfxG0ams4opt6Ds0LHN9rfyA9PXhCryg7SKCo2Qp8YBnd>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 09D19F8009C; Thu, 17 Dec 2026 14:32:26 -0500 (EST)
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
X-ThreadId: ARod8RlPbObc
Date: Thu, 17 Dec 2026 20:32:05 +0100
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
Message-Id: <f423ced7-24fc-48d7-97cd-de0ae8bb2fa6@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-5-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-5-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 5/8] clk: renesas: rzt2h: Move common CGC/CLMA code to a shared
 file
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 19:32, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> The RZ/T2H CPG driver (r9a09g077-cpg.c) contains the register
> configuration encoding macros (RZT2H_REG_CONF(), CONF_PACK(), etc.) and
> the divider/mux clock registration helpers. The same code is needed by
> the RZ/T2N clock driver, which uses the same CGC/CLMA register scheme.
>
> Move these into a new rzt2h-cgc-clma.{c,h}, built under the new
> CLK_RZT2H family symbol, and rename the helpers to
> rzt2h_div_clk_register() and rzt2h_mux_clk_register(). Select CLK_RZT2H
> from the RZ/T2H and RZ/N2H clock configs.
>
> This is a preparatory change for RZ/T2N support, with no functional
> change.
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
