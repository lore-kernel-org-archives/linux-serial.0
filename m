Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820180;
	b=paFKXl4f8gnJ8cr4aMhNy41zHRPjrk1/LCI1FLMm8RqFghYnkxBjrYrK4UqaQgiAXS1S
	 7vgrrjKmRsxnRAx5CqFfWo7nqMKgZiIMmx8uCUK7fIOcvZmwXObm03f42c9gyRJOKPqcD
	 5Ds2bZS3BsiMPi49d+uZckpG+bl4LU5ZGFcNWtFhsHRlwsJF2uosA4asQ0wg3Ggwy8g/d
	 Wzyp/BZFzx7XnmOSx8q/uMTlyuofIaGTPH3rEnTas0Y5yDZ61XM3M2DNZOSsEvffILZ6i
	 qlj0vrN70+hNYWcWkIpUQYtIoLqku+CRjOk49adpl5VVOrOVvV5SUYxyBt0xzaTrF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820180;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dlfHULElsNBQqFvZDpbOiCszfM0Xe8pMxW7GQFacAM8=;
	b=c4qBx1DvwXs6XgfxYxXBLa271+D3zM+XyjrqJ+VCDO7f/Rx54dhNSvsCDinUlixhzRST
	 YVVC3ELSi2300gd0LDFUu4pWrJcZYFcGVQAM9IQl17cS1cNJ4y8+pGIP958iuzCs5tKmD
	 j0WRQ0V1AIHAUlwM1KOXCuThvlKlzjMnfLmK4CHOoJm/T+ywLJ5mEDAUqpwkM+g3R1D9D
	 gKKbTS0fXHCCBpSRDXo2y9NKLynnq7hqK0XUk+cKRBIUz5jgsdbNyYIxyCirEoZ4XioMb
	 mqn2uH5Tg8k4ST/moHIuwRk6go4RSIcj1gqzl8su0xJ3H6XJ6Vx/jtmJS3yrCJnIcOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=JtOjrHdd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iwIjIZVf;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BBD606A334
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 12:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=JtOjrHdd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iwIjIZVf
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DB7D77A031F
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 07:42:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 09 Dec 2026 07:42:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796820177;
	 x=1796906577; bh=dlfHULElsNBQqFvZDpbOiCszfM0Xe8pMxW7GQFacAM8=; b=
	JtOjrHddHRzwF35oOn0NQMC8JO85reMZIWHU1zGZjD2kQ+FMNM/zqhedRPIZvJ3Z
	k7Rd9SspO8XxH8Izb5bRUCDZjyIfnXwYxb8s9GdcFCEMpGuRi6RhkUqDUpg/zsBa
	WbMm8cGy8Pr2c3wvQzM/2CyaE3fmckpqw3CsI9p8cHFQmVdxhQzeZH8QwbmyQl3v
	JdcbCXGt6X3j6T83qGL0G2H3++yd1ZZPo8S+2S3IdfaIWunpHAQWyXKOU0hDQKGD
	JZinCpJyY12iCwAmhiDuC8ehLUw9tiN7vUNo9s52rbtmwv87Epiqq6EQfrEw9IhS
	QrZ5HG3yVCRY65tpanZE6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796820177; x=
	1796906577; bh=dlfHULElsNBQqFvZDpbOiCszfM0Xe8pMxW7GQFacAM8=; b=i
	wIjIZVfVOEY13CMIYg86uLyl9Bg36JsQauDnqRlBFXnQNUBoH/PZymsrNfVpx3lc
	1fwDjVjM4/tF0nWLkrauTl54lGZwX6ElcmX7fxni3skuv8uUC3/FEsKa2DPUNhsi
	+D9A2N3q+LJn93y8TZ0FlFbqTkLrSi2Hskl4/e+su0Ry77nIG3Z5yiTZGV+8+Izb
	Ka+1TEF0S9WGFbtG2V62tbJwP7Dq9qaJFOGHrWTkNENDxHM+2/CJfLyNVp/WY/Vt
	X75+aa0VXuqiA7Ar79nlGSYKw/77QiyvsoQ7RtT8dsU8sXKt3ttIH7BUJMMtjDJ/
	5uwqFFUQ21UeYzSSr6tUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796820177; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXNlcmlhbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pAv7atwBI05w6AkVVUKp7shbCLpg8R9qaYA4N2oz35ty2lZ
	/GelHxHdgIszdpyrdtS7yb5Mc+YtIC41wkC1LSFJFZIGmINWG7g5fL0RamAxpnDB
	apAFjENE4Ls7g8Zxv1sA6wW1CxmTjxBXKNQ/Jbc9MPUQTb7RnXmtYyh2KV89s+e0
	WG3HcGrFCfWfJignUCm2HIw46Rh6EuetI5E7UQatXK8Vmzs1MDzGo1OeMLbIXkyi
	m2rP6kv3BD5cWkpqvGBc8v6GeHlEKw35+fnKGMmGwAu/3xuhwuHZBGh0wsqBMCpT
	BoSPeOd9Sg/VEV9B/jTVbXzChcvhyJDrkk9FEjw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J3edaZuTqR0cppeAFRnFYP6SlviDnLEv6xtSZF7HSHA=:5TqKSAXFOIVMv8e9DbxJXymMhLYFuoNObjuBpr2+a6c=;
X-ME-Sender: <xms:0UwZaySoSMiblADBU5TliYtivJt_iAjm8Z5U_SyybZ-7WOEtHsOYMw>
    <xme:0UwZa5GgAWWpbA43xzrtricMOB03tYi6UN2V2u34AH803cvVx9F6lODpbsvl2UHzR
    H6OLHh1Sm_v7d1TaTmRRjIwdQWvlj5d8VXCu3_2Nz5EbRi1Vgs>
X-ME-Received: <xmr:0UwZa0eoztYuY9VY-IAdpmrpBEzKGr-zj8KsHG14yzI17nX6bsXMj2PsGHo4nq_hVu-OEumGvNyyn65mjejmryG02IE>
X-ME-Proxy-Cause: dmFkZTGxmqPE7XK9m/+o81pc3PnEk9tKBk73Gc/0k/qiRrsHnpCoUvVYqNdPCuMcUUYIYS
    ViCsNdLA6UeNcy3PeeX//p72UCVDEpU6KnBhP1cH0g49QBEKh5CQHR2goT+WkoMVS0PlT3
    YJipPzKbUo8UYHOaW5smBNX/b35HnqrYkWGwOgdBUGQQUmoIbX1YlZOxbJBpE7GaEpiqPM
    IS2tspvCxj1s0PbRV188L5O5Dk41l3bG9v++539ZThTLGM4ssVjN1xcDi3gysVXOzk/w7Z
    YDAsbJtmhcPFWTulvo1K2mqgh1s+enyD+p8RRQruUJYWalZIPZyCpFDh8f7h2z/dJ68Hr5
    //QHJrSrddpaIQ1u2fAzG9V1EFMXxTafkTK8/fAbEyUCOn8hxzz9re9h19xk8C0jDJ9d9I
    pruMbAoy+KKw62WOyuPvEscNNvHNKrNTDnZJOm7q6ItZR29Dly4b8GetASeExnueVUyXED
    YbkUqmW0k+1watP6TPQkuJsOMKTJm/b87kaNEX3T9HOuZk/1zG9niOaJsh0O1CJCsgCsjD
    D6zwIYKfRN95xhvJoiNG8vpYmdetIqKlynYc5RNNE7jZNrzHdqKSHjzQ31Eu+JaMD+VVkO
    bxF37fmeqm3t7YIW3vuwnoHTmdPvitEmLO5l6Pas0t9sNeJ65RSAc2KaexRQ
X-ME-Proxy: <xmx:0UwZawsYXX-2qjuwIdRi2PnioEtd2dtHI3GqcmdgjqiD6Ng-cOUrIA>
    <xmx:0UwZaye8htiVrPOEDgcKHxMCFEeRttUF75AIxResST6mchiPWDZpfw>
    <xmx:0UwZa8rtyZ_7332zkhuiBr9wp6c9BzDnB4X3-p9yM0o3TZwoo_Zw1Q>
    <xmx:0UwZa4_-k6v2KSZtUJmS_QzTmnCSNujDICy5OWXHIZfS5eS40xRDHw>
    <xmx:0UwZaw0ktICkeJEdIojdE3QFJLKiZ6GeEOJYNVoY23JIZf5V0UPsNORe>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:42:56 -0500 (EST)
Date: Wed, 9 Dec 2026 21:42:51 +0900
From: Greg KH <greg@kroah.com>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Nicolas Schier <nsc@kernel.org>, Sasha Levin <sashal@kernel.org>,
	Mark Brown <broonie@kernel.org>, ChunAn Wu <an.wu@canonical.com>,
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: build failure after merge of the tty tree
Message-ID: <2026120913-primate-smooth-1dfd@gregkh>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
 <20261207205946.962696-1-sashal@kernel.org>
 <2026120839-debunk-ducktail-ce82@gregkh>
 <20261208144949.2562130-1-sashal@kernel.org>
 <axg1EsXcg5uv1Cud@monoceros>
 <axhXwbxl2zFsK0yj@levanger>
 <2026120938-crease-earful-1602@gregkh>
 <axkHistG7qn2a3JX@monoceros>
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
In-Reply-To: <axkHistG7qn2a3JX@monoceros>

On Wed, Dec 09, 2026 at 08:52:59AM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Wed, Dec 09, 2026 at 03:51:59PM +0900, Greg KH wrote:
> > On Tue, Dec 08, 2026 at 08:17:21PM +0100, Nicolas Schier wrote:
> > > On Tue, Dec 08, 2026 at 05:51:36PM +0100, Uwe Kleine-König wrote:
> > > > On Tue, Dec 08, 2026 at 09:49:49AM -0500, Sasha Levin wrote:
> > > > > On Tue, Dec 08, 2026 at 09:40:19AM +0900, Greg KH wrote:
> > > > > > So I shoudl apply this to the tty tree, right?  Let me go do that,
> > > > > > thanks!
> > > > > 
> > > > > Sorry, I should have said: it won't apply to tty, Uwe is right. The
> > > > > list of device-id includes in scripts/mod only exists in the kbuild
> > > > > tree. tty still has the mod_devicetable.h catch-all there and builds
> > > > > fine by itself.
> > > > > 
> > > > > It's only needed once the two trees meet, so it has to be a fixup in
> > > > > Mark's merge, and a note to Linus in whichever of the two pull requests
> > > > > goes in second.
> > > > 
> > > > Alternatively if one of the two commits is considered stable (or can be
> > > > made stable) that one can be merged into the other tree to reduce the
> > > > burden on Linus and the one creating the PR description because then git
> > > > gets it right by its usual magic.
> > > 
> > > Thanks for the suggestion!
> > > 
> > > Greg, I pushed tag
> > > 
> > >   kbuild-mod-devicetable-deprecation-cont-7.5
> > > 
> > > to
> > > 
> > >   git://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git
> > > 
> > > which could be merged into your tree and then Sasha's fix can be
> > > applied.
> > 
> > Very cool, I've taken this in my tty tree now, along with Sasha's fix,
> > so all should be good going forward.
> 
> The history looks as follows there now:
> 
> 	$ git fetch https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
> 	...
> 	$ git log --oneline --graph --decorate --boundary next/master..FETCH_HEAD
> 	* 0fc23d8d9db8 Fix build failure after merge of the tty tree
> 	*   eadf17512399 Merge tag 'kbuild-mod-devicetable-deprecation-cont-7.5' of ssh://gitolite.kernel.org/pub/scm/linux/kernel/git/kbuild/linux into tty-next
> 	|\  
> 	| * 89e9e9d94b9d file2alias: Include the needed device-id headers instead of the catch-all
> 	| * 011c25a11656 devicetable-offsets: Include the needed device-id headers instead of the catch-all
> 	| * 019f9dc4b0d2 Move struct cpu_feature to a <linux/device-id/cpu_feature.h>
> 	| * 44b3ba9aa197 s390/pkey: Include <linux/device-id/ap.h> for struct ap_device_id
> 	* | 5bcb6363c45c serial: sunzilog: remove unused linux/circ_buf.h include
> 	* | c7aad0a0dc0a serial: sunsu: remove unused linux/circ_buf.h include
> 	...
> 
> So eadf17512399 still has the build failure. IMHO the build fix by Sasha
> should be squashed into the merge commit to make every commit buildable.

Understood, but as the tree is now public, I can't rebase it sorry.
Let's live with the "merge point can not build" problem.

thanks,

greg k-h
