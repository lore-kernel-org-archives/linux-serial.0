Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533885;
	b=X0sLKoJrWX03cFKIDwAUgjDKZ3/PVw+tRJu1VDstuFtOBg9wN0s6/yXdBYrcDQNHZp9k
	 D7YZnlDIOJdujupSXb9tgSPwVvYuq4H/yMe6B0jwVfCJc0bH+8OehMt8ydOIMCrjJT9Ng
	 W+WgY+Fz1tEEWfUoHdlrxIdJmS7dca4cft0dRMb9wXc67T5PtSGh9vwbt7EO81DpZcFNE
	 GhT1/EzBOxtmUageTeFJg+5cLwwTDEEVcW5spFpz+afWojVUM32hiCy+iIqjWG5LtW2NB
	 bHkWmO9ZsCobEUzvZy6Sr3yKL4elr5YqnPk1aP8d7Z2l9d9vq85CimhrqX9NYRkLUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533885;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=2nEQL9a1Pb+OEDXqqTi6v2hIw3Mu8qr1z5060ZR+pD4=;
	b=NNoN9yn3ZYUADI4EkGXKgpBCBgcGU+zJeixjPT6CPsE58j5xmpuXFNVw3NKvhKmqO4MN
	 SAxZZccDlcBhwM0LHRYiMVvF3xjN0/qno3L2IPxDLcISEWNXmnYSh9A3F989aadMaKMye
	 KJKeGeyLsPQLycZfs/4uB3aOHMqM+nlPO/RYiL57LIrx4sGFn0Rz7HUaG5RP0F0Ep8jUQ
	 cnAmX6KHFbd3WXPYvF3lworvLBMioIIe/BYqzGWgfvMJRtR7CFYNEDwD7n7Tm7su3UU0n
	 8RriEDRBQMB9pv5vb/tkySk5fVsOh4iLMXnkEYtuFblMbKpVItGMJuvTa8K8YPyVYgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=cgVYArJe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tSVQd0PY;
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817A5606A696
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817A5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=cgVYArJe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tSVQd0PY
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B18491380A0B
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 13:58:04 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 13:58:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797533876;
	 x=1797537476; bh=2nEQL9a1Pb+OEDXqqTi6v2hIw3Mu8qr1z5060ZR+pD4=; b=
	cgVYArJepNNFcGfLExGgZJ3ACBZT+GdutejE731EYQD/FuRn4urC8O83HwfhOQeZ
	lEns4r92L/pRkHI1h/TZ2Gt4x84ajulgsPko01Dw9L2GDqgjPlH4WGuiLCNBgoKa
	7Mm4JdACtYjJH9T5xxZB3OZ+vcZ4Cbugo4/ThAegMfhDCk2hg7f1Vyun6yw/kH+A
	IKOe9Yem/WUNkAFChU1WWNs3EthvKOjx+emmBvD4dbg5Io4+2gyT684QL+XuZCQm
	z5Dkymy3LsVCC/nIgWjYCXA7FZ4y3nbIQv9w/PBlknPJZMfaADj12NWBmBu1BS5f
	9bTTB1ayJFbM2ReZO27tJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797533876; x=
	1797537476; bh=2nEQL9a1Pb+OEDXqqTi6v2hIw3Mu8qr1z5060ZR+pD4=; b=t
	SVQd0PY3pYgGD1CmgPB122imb65IUEwsyFPquUqmgNrTYoasM65pqzOAQujyt+A3
	x8YDh1KfzRr9lCuGuIOvwOBqcsK1ZM0Y4jHg1voSYrRkZMKijQieTUE81PRLVDPh
	HyXHjMFPjlXVz2X58vMZxMJlszIzSvpGRXNW8qg4kF2nACzNkj7ENAuKTi4UdTNr
	T2rl12vO4xPQiSY0SJXzHUSgk9chv4u67IiXLZcIP0BNTTia1wImmWyb8m18QUyD
	uu13ptb6hFVxJHtJ6lZhRSE0CZvxOCpNrG2LV9h+FBZ7PBdWhJk1clU/M95nB4LL
	nzalbQjoKd+yRtczJel3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797533876; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TAZ3k2qcb/hJRPFBtm3QpQ9GaM2wah5FKArIIJNr2sOLUPM
	CIwKj+c8Jr+EPr6YJYhsIOTRjsaJoAXxGb+1EpsUAGniAxe4oYVJiamFhyKlSWXt
	rOSJIWQg2Al9K5w8cENE7XAhg2OiXvDIeRlEwEBcGX9TvktZd4c1QYGC2ePMMJpb
	rnkNDAioiahXd4D2fPL2QM1g1dNcAEiBPmMED8S7W/SSOe5ZnwDrdvHuOz2FiDpJ
	0YJNq59C0VDvnBNeEve63sPscDQNvqtOch1C5DCJlwk8+SI2IQGuNbe3QU63VYPv
	/CaMmrtKnjtPiDPsHAdgrNg4+I5oSskXV9ufFig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9OgxeiQMoJPJnMhpRSasTK3m8O3YO/oW76GBsLUQB6U=:2R75thxdCIizpsQwJ7x8aH85oBFN3oRRSsJh9fElMTY=;
X-ME-Sender: <xms:sDAkay80HdvkQpLsa_9v01yxdepfN7CvzW5H9uNs8swnPDgh6Upsjw>
    <xme:sDAka9hFNEFcKhbmrNMBGE1sbhWnqerRddi3clq8oiGp0KQTD-SaRqb8RTU8wseEO
    SqFWo0XzMF8x9Q-ioUFudsqX9NpdNqZ6H2udKfZ8xnW_JlpIvQwhvcY>
X-ME-Proxy-Cause: dmFkZTGFhxxNmrzQZKACG3wrQolYm0Z92o0YriGTgW3F8DJT+DUSOE0G2Ogq4Z/GDhK22c
    L/NYjiZlmBt9/PjTm5rNyQottTHwXs8Imw/nfZ/lTWgEA+Mmk0RfVE0CKlz0+jAqD0Jn0z
    aX0tWncn061G4i5i2j5L0pJgadsb5DkisW5BL3zJwf8vMVZwPvGblNNQ5jQxAtnJY0S5en
    wP2pO0Qcd7Zx25s8x6xA01rwCjdbPfSWZGBwPC/q7W8wj2fOyk3ID0FHqjbXH29riBi4HP
    UZGa0lCquTNNCUR083zA1c6l1Y6xC5aUSJOaApZeG/Ev/RaomTxqXjcwpD/flUaZu2J5Rh
    NmdtfHoDK40QcvT3ZTh5Cx1/laD6SRDIkwb8XGtGnYNh2vn0bMVEzsCBK0o9V86ZnO6GHO
    8aA3USxbyZsYTGVkq2noQNtGUxIJjJmfRmLGDsdVbXBqZJ2pA/i169ZWwUIg4orIIspJ4L
    BAGhuSnwpYsnq1j3UoO8fJDem5Uyb3crUAmoSGyZ345V04EFTsqS90p9vMC2w5zJQerNMa
    06FXb9WgH1zuuTeEtQf68FPHGPPuykY+J1OCPp4Jd50ardnNpb1GUofItHE++stBGPeLOs
    beNGsgTJzJxQvozkb1PblF6Y2jed6lIfJzsPAS19PmjUCtbU9DgSLn8bjHpw
X-ME-Proxy: <xmx:sjAka4cuh9u3q3-3XztzvrMb7CThyqoqDu65Vbfwdv0oOYuBmJApOg>
    <xmx:sjAka2jjUZDidY2osJCflO_goTpSg3SLRMf6YLBRnxnIJrvxPFK4Sg>
    <xmx:sjAka7LlApMeY_4tMyNMvmN8hGxNnrovNtHnvis31EkPnWoJz7ojIQ>
    <xmx:sjAka7F39peCu3RqPkJzMdYiQ0bl2wS32pCjDY5P1uxbY5WUxZpERg>
    <xmx:tDAka707ODpvMsKln-68FBVabU77lpRJubf-EVnhtqXbrjT0zfhsLsMt>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8439EF8009C; Thu, 17 Dec 2026 13:57:52 -0500 (EST)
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
X-ThreadId: Aofgm9AU1yMZ
Date: Thu, 17 Dec 2026 19:57:32 +0100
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
Message-Id: <e71cafdf-fc97-42f5-bb36-f24acca4de3a@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076) SoC
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
> in documentation.
>
> Board documentation link:
> https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
