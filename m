Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590477;
	b=3bA+n58Y2pWn79z4zVXI2EJHSc5CEfHJwKkSCOMA2rHz+k8NuCHtfJgPcbsASyJD5rWF
	 AmbrnTyQ4bQgqmAiHtWELH0c5kNftpH/WmXCUSUKLgvB/wU+tEVwz6KRbTaZaEBPKkjHl
	 qZXNtnJuapqjzGQXy8szv/9xHGJEu1mhzS66TiXR7jOpOqzncnOiRMwd4nwJRBz9Jcb0T
	 CaW9c3ZR6fHyLzE5mY8vhzPsrKiMsMCfrA/2eb12zJKoNXcH5dANaswjgbMLRM+ilhwIs
	 Vq9WnndQ5OKhbrG3C9/9N2G/0h8uzt5NShNpRLaF6+DwyLS4mLEgBCO6/t6jGD2aJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590477;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ADp1tMKfvcEfANLl4dWo4JAfGdJg2tzLLHaAI4G1is8=;
	b=maFUFQPuVpN4Z5EPqQ+KuNJOMG+hdMohjgah2D2ddyNsH6FDPB5clKWed4o0FJxZcEJp
	 Fr/pV1xZILsrwIMQvT36wp6A9JSC+rNeJn81cf1kFfzBcrDavZYRE/OZbYLfD3DX2vUwc
	 8n8WyW7dMpsuhVrLTbQIW0EzOOXDWikwV6ulJCOOQmQh87cyvcZC+4BGWms8gmmKcbJQC
	 /OrGnlYQQkkSCd1sRp44F4/BprLogQsfjKT93moD14MoSfd3niTrgLzSOh4bsfCw4gbRx
	 Dh9lLLsH8wJ4eFC/4YevLTLu1Cuyf29gPhDYyiLv6A93iBPFGCoUBgFPGxiJj0zMrnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=O3no3DYY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3hOiVM5f;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FB9606A334
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=O3no3DYY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3hOiVM5f
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 0EE4F13008E1
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:41:15 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 05:41:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797590464;
	 x=1797594064; bh=ADp1tMKfvcEfANLl4dWo4JAfGdJg2tzLLHaAI4G1is8=; b=
	O3no3DYY7FL7dGXPBYgMS6TRJdwWgUpAxpaRZtTfa7f3hteX3iO4hlRSw/uLO6Xd
	LS7V1FM/wMa9tYgSBQXLyxRy0SatkVfAbU9yEZW6DNZUk7MhfyPuv+O7Bp2zLg56
	YOX8QLtUc+X+2o1XBOhZ+XJcRtxqOvGr+buqxv95VTpovONP7zM7b/uK2AzdGah6
	0i+H/5BMiReL71C9UFf19I/dlA8uqWgYrDVVzypEbe5FLd+ZjtHR9MbVGnvRqwK8
	j+9yDUqhq2+GvEFqJMIVEzpIKIMFrAtWESDpbns30FSP2WkEeQIpticjVWfce1AX
	S8Dksk3qH2x2p+/F9UD7tA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797590464; x=
	1797594064; bh=ADp1tMKfvcEfANLl4dWo4JAfGdJg2tzLLHaAI4G1is8=; b=3
	hOiVM5fuY5Yn6EIdRJJd+/Q0oSL3MeSpr/kaCUQZ7D3Lub+p7Z5D9LW3M/3O8s6q
	+dkQAOy5qDCwqBMe3POO2V26bpRs7319HldKw5K9bfw2lCb9PQP/H3DVX7iYsyDq
	KQvYkN3yqU14uxTeHC/zsxceFuZMqgQGVZKfy+7qnCthqI5ls7ifiJEzApwbevKV
	qz3q4otrDHaP27bQXTnYmNL3sieszWm9jeuCOkBt6QXnQnsug6L/eogBnD5EjelQ
	IYjd7TBKV1kuP3+NBy9AZFijCBy/f1A4PIM5yhhFr8chsTJyIz6keOVLgf6O6sC4
	pEec6ZCO8dNLfpkVNdBkw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797590464; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jZh3E4UEufRVGNo3KKrIjdU4KFDZUFmM1BMZbj0pBKGo97B
	L1pKImMDIvT0iOWLWjwZ05b71zmtti/UWOR8ew0AV3FZZI7QBVAK6zUxNwCJxdi9
	ghFOIdRDTbdh6FZ3jSZdnfduJiKquXJ4BBUP6rYKKh4MLSpq6Y3GtJPg82fbwdW0
	BdcTLI3RtJd0lvU1/FPlFXEX7L69lcZAnkQVGFtX3Ay9z7Tvqhx6dqdFXvJYnbgi
	W1vAts8KCbkvqM2ix4RHPjzVv6aUJVHKT5mFspR6uMaGvWGOQTEOlgWaIOX/g40g
	ucAT3bIxnsO8d/36K608u4qVpO7zITTUgsZVrAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lwlTodqLjXqoF9I5iO0JJFWPA1tcRC51N0EWZcCPGU0=:sImdQD8tcV+UCKGuAmkKdX4mVnNPPDlyI3oA8CuSGqU=;
X-ME-Sender: <xms:vA0la04kIZ4tzQGdzf6u2o28aRxndPPp5t9dKEAXj1zWmNfQ4eJBNA>
    <xme:vA0lawtdMRL_7G1-z21f4U-4U0c3AHAUTpp2-HfyJvMRwMzpIwF_OINkTg5D3y0ct
    VB9VmZhGlB-A7SS2InUa277zyW-dEvkXQ3YXS331-seWq_NTdlxlovi>
X-ME-Proxy-Cause: dmFkZTFs8IJNm5FlXGt8a7Ec6b3CDuKXZkM6KIuJVCRNMemaR60jfQbQUPH6X0U+eQImo6
    y0/FMaa8EhOgEhwCToU2bRNb6HBAz07C7j8JXNuGqSZdoH5RN2654kRqf+BZdM7uV6uTW7
    trML4juRlqstBRauPGyxFD6K9dZ5rCA64474OACKbe3oR/5LlndyALWZATggl7Kouf+wHE
    AIZ4PcEA3kBeWreVlVR7hxLmxIos4W3caMvBBZ1QEgj28MJFEHCv/X/sFrs/KjK5ZTTDP2
    2s4EZH/ATVg8FQdiPwSQwC1pnrKNGcGNOA/zOn08vtXoL/Liz1YbZtTzcOTlZvQCMOeZpm
    s79LwOBVbpZ1focET/3BdaI7ev80gq8B9mYlATAN4oseyJnwjKW+F6iSd/1e7DUcX3JbFI
    WZYUkS/xHRyoLT1xsDAJUbhRh57gCVcZ+J6TinQfmC6XL4xYzN/bl01DsQMr6MGKe1oEP4
    OCLhJpcRyLvpHcpH6xHQANkFO/Ec2Mc+iZvXRP+hyDHj7If1/E989f1oGJatm8tvCSB/UV
    J3p4CP3h++gHLQIdxpjXf57kqNuzlItZu4oEd3TE7o1S3lji2KgEwoE4IHs9VooU777BlI
    OIbEC284R7op8hCQs9LERR68yLRfBxC367d1hr9LnuSjnRwR70n5jfa3B1LQ
X-ME-Proxy: <xmx:vw0law6Cs-TT56slvhFlcQ3ocaT_9-p3LTVSMZLDudrOwnsh0jcXrw>
    <xmx:vw0la-O9sF3ZUnlHrHk1uVpC4CVNPEM05Ut8wj67rhTZ0EX7KkR2Mw>
    <xmx:vw0laxFuFFA7E_yjC8Rbeg0MHgXUS4dZlLB_ljn5Nqczbk-kbswQSA>
    <xmx:vw0layTihvIAMuiQI_1pQfwXUz0WVKy7Tu0iANynJCpx9x9owPII7A>
    <xmx:wA0la3r-xY2CV2jJSMlNmxUB2M7Xxfh1SI30E-whs_VyXco6aL5VkG9r>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 71CDEF8009E; Fri, 18 Dec 2026 05:41:00 -0500 (EST)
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
X-ThreadId: ADqWBpJERY8J
Date: Fri, 18 Dec 2026 11:40:40 +0100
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
Message-Id: <56d850a7-ba0e-4ee4-9c48-996a322bfca5@app.fastmail.com>
In-Reply-To: <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the Renesas
 RZ/T2N eval board
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 19:32, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add the initial device tree for the RZ/T2N evaluation board.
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
