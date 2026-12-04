Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387413;
	b=flw5/mSOjIVnHLnHm1KsOtoBW2K4UwO+eA4CzispdFzkmhTbmBw/+jY2kHkF5F8yOp9X
	 AtPppwkLjPpmVjn8VngTOfXYy4NWR5tktcxJWVmieaVr20OvkPV7a88Wd+ADJQFZmmENy
	 Z201I861RrGMseJgbasVVwJHssXC1PnhS6ZcWmyjMjtuJiOPSh1QuMgV0t7q71hAnOniD
	 m+UOSo8bMxDIoDwSnf0Q6mmqH9jh7V86W+Y9n6Esra0M58sYw5kx1L5O5BIwHtikeXimw
	 V0xSGlbrvEAuGf0rKY6yokmkYU09JR7ydpTKhOfpVBhLH1WVz78ZirQDPevtBfbi3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387413;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MxcnD+WotWm9OyLCmRlgAW0O9pXOaLfZGIsNiLbgp68=;
	b=hNcrI5JZqfF14ZaXbtY34okM+Lk1SrRVChzW/AkGIa1QyMvSRYzpPPyXfIsGpEGz9lnz
	 qvH9qiE0Vc/EYIwU5uzyG9v4taP7rmNh1cv2RgdU7ZoFTrSmQd5gPplQrYmGz24qU6rJ2
	 6P0KGoUBsnvjoMK5dLNETHc3j44LCEfi3pV7ejS8dSm/BmNxHqXP/zSWsbRwSaLXBcoov
	 8oEL3QG5nmQjO4sCjCLMpm8qp8gykaCwXrmhEJlFnAs0qQna6XPb9NAvPVdbc/pK+moBa
	 KzIfvl4ArnAyrx8YTZUKC2f+7KAbNfmRz4atX/Yy7GrkKXDiVJqCYBFpWEDnnHbZCwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=R34qsJLV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F4GdZfdp;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54106606A32F
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 12:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54106606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=R34qsJLV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F4GdZfdp
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9EC167A01BE
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 07:30:12 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 07:30:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796387394;
	 x=1796473794; bh=MxcnD+WotWm9OyLCmRlgAW0O9pXOaLfZGIsNiLbgp68=; b=
	R34qsJLVRe5tEuCRz3JwnfEFQ531dRVy8nBYIqdQY8/wrpbnPrzP4gisEH0qNZFf
	u8dZGEk/hCT5KTHtusQ1OTu8nPsY2zurcoDMG6zBZwOEUGwE81ybIU6xDbou5ccR
	4oi4bK1RuJyH540pGewf6rsd6CrjzuUwmVi9m3y3LHz7PPMYm2nlfs4ZThGW2+vb
	bI1LZgpAybJCZljSA9+IEtNak7iRhhqCIpAmuVOTHTmz4vt3SlsQ915KaNSwSPiP
	KnockGNljPuTuMbdEahI/r4B0jolcdim4j3K6HNzq3VwVGf/oEQcA3pIBdMKbi8R
	4Bw2gmuu0t65t8YVmFwVlA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796387394; x=
	1796473794; bh=MxcnD+WotWm9OyLCmRlgAW0O9pXOaLfZGIsNiLbgp68=; b=F
	4GdZfdpXivATq93vdBBTCsKARTx9yfbS7k4kcb7ZQZDvax6whQYqKM4vDMCKUloc
	xM1kg75JklMfvH6OfENgOzq64qhSBV9DI0HwoKkKG+6Oij3OBq0+j/VsaBufb6Ew
	BmMJgRbX31qGx0LQtrj1v6V5EOTivu4YezBbAgmlM91FA7ZYf3YLfmxtUq3TQjDP
	H8WFCaL6LYlCPi8SjtNM9CpzYOdifrndwND1sZ9ioMQI6PpHP4IGjD6Snxj/V7KM
	efROr2PR56zejRHotwIzgGEhEy0QA6idpn4hJxhkxghl9KLoedf2yS7KRnapU6WO
	h68nVsP0xqkgXEHrYv7Iw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796387394; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dLvk+JL+EOs5OilhyOlMn2O9WbjHMFSXTlfwBZUvGEE4amj
	lY0zrSzpa+9/7XJZxJ6Q6KDf+d4BqGiT+T2JnQbmAxrmoHpd/3gHTiO1A+YoOqAp
	IWoi73mDxtESv4LMia8n5eu7DX8oqzUct9pE45U/C8bBS5L7/wGZfvkUr98+0+/Q
	pJTZ7am7rBNtdym19YHKw6XQUKv/0+L1f7sW9kbck45OF2hG5ZAha7f5bY3hq8dA
	c95GVW7ps4ZY8Tlv3OEtbinrkUOyGmhl+ht6OVg8waXUnfecbdEZZRVPhTXXeuRD
	DOup9OHVf3wKtbEJUh8ZsFIECO5QA4GsYz5ti2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Bm92WeYb5Mqxw+ImyrDDeperVJ9HO2dtxAAxXMzQWl0=:vL1TqQHGKT8IMtHrQ4NeGofUdsGH9wMxdRgSCcFHHQA=;
X-ME-Sender: <xms:O7ISa6ckCaXOksmJVy-iQRnhG8EFL7XvIXJbxOEW84vmcujqA2LStw>
    <xme:O7ISa_B4VfP7PsS2Ogybp3n4DTNCY3Jz4zZAKbAs-PK08_QdWhVweuQ2b8KL2A0v-
    uyRq0xsgbssqm6p-S02SmGcIvBBTBwSSJZzl6R7xY6tfLoTqB__NrNu>
X-ME-Proxy-Cause: dmFkZTGDt6GbndPsD+zGYf3QqO8z4r/Uok3IHkCzVXdjwDYZQH+dstm6R5kGFFjGeUiia9
    vGcw9ADPsdJvYyHl4U4SBxkcgc9xhfIcONmi78Wes//yzleIq5I3SiTxV19CL+W4tjEkjl
    in6h/bcErpSyDdwAHUf3I6e8rq6qHsYxujhlf+dinfegnE5Waze+ll/e2hcwZlP9GbVO84
    4zi1Kt4K0rX78sp7BWHnXlTzCRV7BRxNYiSP24H/tGvwfADp9a1rtBncBe38JhVKVeCNBS
    lpDszl4O34U5lAoaKVJ46FCUBBXW54fNnSYO4mbuO40sWd9MsDwl0ZdNQRc+vPWkUO1WJL
    itdjUjFz/YuHtTKKb0VB4GmA5SuYLkM5BGbMAhtpc2sm30DnVdMTfF2BH8NnWeUfCJzeFO
    bKsQT2JFsJ2l48svF1ZvvxIhBvHnqgK0DTeR5PHYdO/uS5Hfsy+qIahEnSGYJu1db5xXDq
    WYM/sWH9kNA924rj2R/r7g5DI1OJrn4PR8gxfymgM2Rp0ai5h9KTfBcmkun0+fhBax8jgK
    fh80sNFvA7WIx8zIMVUoxQGUaNgOYnGdiXeVW1/Cvchvd0EkHBHRidFb51MUxN8/7ExnQK
    s9qv2wHdVBa9ZX63xgX8s1bfhL+J/MBXD8G6o/bNIZT9F6bxGWDxIPOqxGPA
X-ME-Proxy: <xmx:P7ISa2kB9SpW55Kmy_FOFQZ1ceXfUQW1b93Z-jbRpSPO_1A5f1kLHg>
    <xmx:P7ISawqbIlA75L8mvGyBlUS85rlBocqwuCKPwfaHHNtSVSqwpcVDOg>
    <xmx:P7ISa3YIshAu7Ptq3qkBlrRe2kK39G56BaxGy931fS9U_YX984DDhA>
    <xmx:P7ISa-HN9F3FeF5bN-mz1WIbHT6tNjhr8j6Mz1qm27PeNNiBsbKfcA>
    <xmx:QrISa7dDElOz3du607v_Pz2xrPG7--r3z2ztih_YXfIWA1aAJKbADQ3W>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B491632A0099; Fri,  4 Dec 2026 07:29:47 -0500 (EST)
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
X-ThreadId: AU7bKarcy32Z
Date: Fri, 04 Dec 2026 13:28:22 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
Cc: "Dave Hansen" <dave.hansen@intel.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Daniel Golle" <daniel@makrotopia.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Kees Cook" <kees+treewide@kernel.org>, "John Crispin" <john@phrozen.org>,
 "Songjun Wu" <songjun.wu@linux.intel.com>, "Yi xin Zhu" <yzhu@maxlinear.com>,
 "Rahul Tanwar" <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org,
 "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Message-Id: <c892940b-d6ac-48b5-b7d8-382c21cf9d3f@app.fastmail.com>
In-Reply-To: <20261204120238.1mXwomoY@linutronix.de>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
 <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
 <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
 <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>
 <20261204120238.1mXwomoY@linutronix.de>
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 13:02, Sebastian Andrzej Siewior wrote:
> On 2026-12-04 11:35:28 [+0100], Arnd Bergmann wrote:

>> We could also consider removing Sodaville/CE4100 altogether.
>> I looked at the platform a while ago while doing some patches for its
>> serial port and noticed that it was never actively maintained after
>> the initial merge and support for Groveland/CE4200 follow-up
>> never got merged. The later Evansport/CE5300 is a PC-style platform
>> rather than using fdt.
>
> I've been told by some folks that they (at the time) use "forks" of
> Sodaville and are glad to have device-tree support on x86. Also others
> (unrelated to Sodaville) mentioned they use DT for their own designs.
> So maybe keep the device-tree support on x86 since there might be usage.

The context here is adding another DT based platform, so we'd keep
at least one of them around either way. We probably don't need to worry
too much about consistency between the two though, and could remove
the old one if it gets in the way of the new one.

     Arnd
