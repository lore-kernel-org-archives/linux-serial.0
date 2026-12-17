Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491388;
	b=Cyw6C2vn2ycUQQazu2S7v8TZcUrv0uc+dBv3Hl1/GED5vLyd+vibHJtTLV1gTy9HfsVK
	 fZZnoWGnviQ9EFMd4Fn+GLTB62KUE4F6D88RHl7x+2WyQrC3ERz+oSXalD89bKcFi/Of8
	 sCk1xL7ZG9xOoVkjlE1gjt52+pfSYe54q+HJDrvpMLQp1gzZcs7moUTR9DwBw0EiFCobh
	 3UCItx6bq5rahzkDakPbNsgP88B8b/HsY7YTYKruBHEXIaOrv5IwDP1X/ALOiOkRLaWMS
	 iL5LIEuioJg41Shqv28RWIlR4Mto7ZqXfUmyZ1IUL0PgF4AKjXhlSnU2vxYp0dm2BBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491388;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w6uxgagNwJN9IoHx2OKJRJNViB7P9i/Jpvpv+Cj5R2s=;
	b=qbEa917Fi3+AAG9MTy9rN/zBNXRwnQK4Q/TKfak8hkD/5Pp4E51sAvotW8A+3s2DdAYk
	 qDM4iSzj04aLIMSN/+Os77tqeqiYshcXCWIVSbVUGHnPyMkEJob7fm8jAPY0EA+thGvmQ
	 N3XYVECbx/lDHlg0Mcad20PR3VTjzuHrmAtuttF6Kncx4rFNoLB3a0zb0JWLnuQpDEm6P
	 f7d+AjY5M0pL+JHLStf2Vlm89Mw7bOvibVDHEWoTGt0LR3cnJKkDYb2sSwUywh0g1Gpd3
	 e7CVhCBrhda2ZRQMWyNN+psYQsqGFYmyg7CSSqoinTQTvZQnlaDlYBwJvN/seG8J6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Co8LSPYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E42606A31D;
	Thu, 17 Dec 2026 07:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Co8LSPYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18721F00936;
	Thu, 17 Dec 2026 07:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797491388;
	bh=w6uxgagNwJN9IoHx2OKJRJNViB7P9i/Jpvpv+Cj5R2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Co8LSPYidXL3zP1Ggo9XzGA7EAYBPJO6B+qGUOAu55ssHUZWhRaENgj+Ktc3s476S
	 5GWVavPX/diRJc3ZUkOA02RxuKOhNeEoVNuzk0jG5hnVYGyWZ0zbeo/rY39iKFDnHZ
	 mck+te5BO6AUIGWGC5MEMS3JtxtPZznC5PxsBj5Q=
Date: Thu, 17 Dec 2026 07:38:19 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: cxg <evers_chen@163.com>
Cc: Daniel Thompson <daniel@riscstar.com>, jason.wessel@windriver.com,
	danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <2026121704-grinning-reproach-5866@gregkh>
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh>
 <ayKWIW18A2bZ9zjz@aspen.lan>
 <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>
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
In-Reply-To: <db423def-2a0c-4acf-a48a-6e1f6a74c663@163.com>

On Thu, Dec 17, 2026 at 10:10:57AM +0800, cxg wrote:
> Hi Greg, Daniel,
> 
> Thanks for the clarification.
> 
> With the default CPU roundup enabled, sharing ttyS0 between
> the console and kgdboc worked in all my tests on Linux
> 7.4-rc1.
> 
> With nokgdbroundup, I observed failures in 7 out of 8 runs
> when the UART IRQ and KGDB ran on different CPUs, while all
> 8 runs with both on the same CPU passed.
> 
> I have not tested earlier kernel versions, so I cannot say
> whether this is a regression.
> 
> Your explanation is consistent with my observations.
> 
> Would it be useful to submit a documentation patch to clarify
> that a dedicated serial port should be used for kgdboc when
> nokgdbroundup is enabled?

If you think someone will actually read it, sure, please do!

thanks,

greg k-h
