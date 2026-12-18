Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586521;
	b=xbmBTjZhRWX89nHeaZsMUQNHN42TXCW19W2bXgdRZmKzr+P6iFK+ApSqC++93p9hrynh
	 csqc/fMzaQJVFz/XjyZHORAxYvyenqqnuZ0Lc2cUCP0+ihE0mF7RgjVF0ZTW4eTkjrDgY
	 7oZLe2Pt/PCMMQ+w+DJoWZ0MO7/nbhmMpB2C4B/LrCs2itGZNRWpIs93o/3jbUlufGPFb
	 I6jkvcW5OXIND8nOJYd6jJgeQKNF2vmLPusetKvxClBfSiRLrSeP3n0oouCZJsJRMdmEA
	 czbFpdFGjz57Nr4cjixBn5WkxvsP72rXE9DWEP0Cau1FJhmhmzQDNAaKhSFaTH1KRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586521;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=RybZlGxtR6Jf/3FcFlNxCrDGRexJNeCMCQ8UMwDIFuA=;
	b=3kb2PcBy9oKSIvCKJ37CxQHjQaw3uPKYFffNpYwZniFJuqtFO/ytn75bm12/8TONihvG
	 aRFhk0YU/USNdv6YPgkR419ND4Zk6a6R1Zsp5OrNU9cUiYT+1Eg7fBxTRjW6ClEBRzqaP
	 X3rofxFp0/5KHpdp8uKoUqPtu7QJAEoMsaZ5+pIBLkAcGXPX1eEQ6MchbCtD/FSXh9/6W
	 ex+3ZQyqpSc9mKukQ3d+aBHTdXgJMK+FZ2rA1luNUqXLWsQhazrYtEJSv9GutXRHcQLnU
	 BijoCclnhlOIVjWAHdgw+Z3jQhmdCxZx+6mA7CBITT2KxHcwvkyuZPXCAp54fGhKoEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mEpoFRp0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U6NslZXz;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0099606A338
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0099606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mEpoFRp0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=U6NslZXz
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id BB4CD130081D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 04:35:19 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 04:35:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797586509;
	 x=1797590109; bh=RybZlGxtR6Jf/3FcFlNxCrDGRexJNeCMCQ8UMwDIFuA=; b=
	mEpoFRp03TgHzmiB2L2D6UmAHExw277JlxO4DaB4ce9Uu6AFYsEUWKeyZSznlghP
	rm/+xD76TFyrvj+NPIlZbADlXLxvXTMUE0yfatkg3pqpxkarILWDu+T6BGFZFwC6
	fWC28lhLIhNv4qQUb1wxL8K2AID2ri1nhK1ynIP5ficeIoUPUdCGiWkYk7jHJ51Z
	xacs7S4j1yW5+f3kdZTj2DVEEdIYza2pAz+KIQ1I5OcxBSrXZ0Fz3+0n2QPIYFfF
	MEKT3EYbupyYdieM0kB6egU84SAXbOshYGxEiz8wdq0qBN7UWbWxs+l9OfurFGL1
	a+6yvKgXrW3M1VK26KXqHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797586509; x=
	1797590109; bh=RybZlGxtR6Jf/3FcFlNxCrDGRexJNeCMCQ8UMwDIFuA=; b=U
	6NslZXz9lvqG9PzO+ni2Yb5h+FLTwHaGuQMRFZiLIvkHA/vdLWOvnLOOGuZU8NaH
	cFffPqykTsfEH+DZ8BQvlXRVEoCeS97jQyUaUaw5X3Sr8qsfDGtD2yiahfyQK1SY
	t/Y8ICGb2MCX59Yxui7ozRjDQ7BGv4PMG9mh8F4jvWaKvSWby0E9waaVBObGK81W
	TTtOfCpVZjl9+TUVEB01XPpMZ8rgeg0s59Qamf8nb1+lfxEQea4m5p9wasgbQcIg
	wd1DZ8HUMuezvbCiaTzPMrY15+lMab1/SQ3O65iN0aVnJaLe0a4Z9cUSwTnJFfwv
	D/aw9m5jvW5yO4HOh57Jw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797586509; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gnbzSWWo93eSt+OfxUAJ0KKhu+GGG57wkPKGAU8DisXbAm9
	Ldd77ERv3e3jN6uVyafdHg6J4qlK4cmjTwcPFJRHKT4FsGyfbUN07qGIThzQb53g
	7tzrhvAtVvUZsvZ36eU3WJH+QPUqiAzBn6eWFgH5D/5j6/c3ChOA+IDm67jrl5g9
	p44+HIzoy9eb3JaQemXLM5Qc2Ikrq22b6X6ce22Pf2xu9BK2jJ9qiAhNPqW+Xefn
	nOIMBQPMf0X481tFEHDmzN6ZpK2KC1Gd5Qi+3OcKQxjGZGb4ISFmLaBjO0rcCg3e
	M90gw6kuyGse3KmB0IYZgrc2el7FuqjxvALPvjw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P/EQWxUjf2I9rUTqlA2jh0QPwB3N39TXPvkYirqEKx4=:+qTlQMp6zGNoTprziJtaANQc4ll5o2mue1zLoAWP6Z8=;
X-ME-Sender: <xms:Sf4ka39ES7xa5CAVWnb_PutGjJlQY4WTSKmTgxtEjMIe6pantDqNsQ>
    <xme:Sf4ka-gXOe5TRXQu_pNvb1xgWRJr3ooTLTzl1y2ak-o_AvlmdWfYSRpfKDEGIFpXL
    DnwaA_gZ9kciRzsfY23cDoIQScqbvhDdaeTCmQ_dx14u2DWqinGk43D>
X-ME-Proxy-Cause: dmFkZTEEVrgD5mrdGnIcd0gyC2OdK0y3bBvxqUU6dXq579NnhkIVgW+ZTtZpRaCv5rFlRo
    NkEif1LQkyKKBGOBh7RRyTvWN9UGljnTvWZalF09SPUtMDlBFNz/CdbmldQFtAPAwb0b2f
    QXE9oIdzMMukTauDmgS1Y6RNVPgEUbrwaTGP1N2CbWVFaNXFV3T+H6fNV7uO2V+/6AmWJq
    wfeNcd40PCpNe8m12BkoPBJSnLqn/TV6M1yMU9myY/RbFALrnw8ZwQjwWKlzxmekS5vvtx
    Nolhqa8Cc47ma0dLWcWTBUYkfy1ZqF2oRilopSqt/d1a12Dz3751rV1VxYW6Dh5d+0Shm5
    CsnwxrNNxH7memVZr3UA5hlllto9+9btOiJHkgKinBwbXITd5DtMsrU3Lqnm2kWAtLEviP
    XXFQRqX+Hvg8/4nbVg5STHK4KRTJoo9vAsFbGkWokFZGe6HS3TuHS6xKZCxqUZPui38h3I
    PUxzxeeol6IPkzVDZjMZpEvVMibWgpUnyyiZmGioRXESf/uAzYWkJJhERPwQsovR0Zx5zW
    nEPcENf2oq4ztuBjqiO8GUUpusD51BGDP1OEgpAFn9B6Knp5W/mKrufDXchysGOoVtfj+5
    FeYO4YimIvhNCY2+KqtZ/VnQV6dw+Zw1ap9zAoWrD4EYewSFdOwUt3LhQAUA
X-ME-Proxy: <xmx:S_4ka1eeA2ekyqFp2jcyv9e5Us7Ee3IHPoOJWfSX9Mh4B5UBWLHkxQ>
    <xmx:S_4ka_hegjQjERcJ-FPtThtKTdrLS4DOOgZkE_Gy9OMyPRTu_W6Krw>
    <xmx:S_4kawLiatPGlRQd580MJN6SbN6TlEZxEVIzs0gNvdmZ9hOvMFZ0FQ>
    <xmx:S_4ka8HFrGoMHkkrC4Lwea-dkJ5tQK2UlegRZcRJBDFiF3DBOTQnIA>
    <xmx:Tf4ka1_skqfQlkSCnKClRatjG4v-oVCteJ5KXRuHRoFax6FMqjBfoq_2>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3F3C3F8009E; Fri, 18 Dec 2026 04:35:05 -0500 (EST)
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
Date: Fri, 18 Dec 2026 10:34:44 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Biju Das" <biju.das.au@gmail.com>
Cc: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Message-Id: <a0bd059d-a1e9-410a-8669-71f76847be8a@app.fastmail.com>
In-Reply-To: 
 <TYYPR01MB660344772E358610296BDB2C865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-4-16d01baa330a@bp.renesas.com>
 <5f28a4e5-13d6-4c3e-a354-2e2152e43a73@app.fastmail.com>
 <TYYPR01MB660344772E358610296BDB2C865C2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Subject: Re: [PATCH 4/8] clk: renesas: rzt2h: Add helper to check for RZ/T-family MSTP
 layout
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Biju,

On Fri, Dec 18, 2026, at 10:24, Biju Das wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>> On Mon, Dec 7, 2026, at 19:31, Biju Das wrote:
>> > From: Biju Das <biju.das.jz@bp.renesas.com>
>> >
>> > The RZ/T2H register layout is checked in several places to select the
>> > MSTPCR access method (cpg_rzt2h_mstp_read()/write() with the
>> > dummy-read delay). RZ/T2N uses the same MSTPCR access scheme, so these
>> > checks need to cover more than one layout.
>> >
>> > Add cpg_is_rzt_layout() and use it instead of open-coding "reg_layout
>> > == CLK_REG_LAYOUT_RZ_T2H". This is a preparatory change for RZ/T2N
>> > support, with no functional change.
>> >
>> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
>> 
>> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> 
>> But I doubt you really need this, as mstpcr_for_rzt2h[] and mstpcr_for_rzt2n[] are basically the
>> same, with different unused gaps.
>
> There is a difference in number of mod clock[1] and also there are 
> difference in entries between [2] and [3].

I know, but does it matter?
All of SH/R-Mobile, R-Car [23], and RZ/G[12] share the same register
layout arrays, although they don't implement the same number of
module clocks.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
