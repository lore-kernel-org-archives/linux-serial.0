Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333761;
	b=ICXldUP3FS72L9IQ49qa4bgpf609/T7pGcawSUhWYzdaqMabiHheM8uvPUJ0aOaXffW8
	 6vbE20gzlqrNkRthuzr3mWe3vLmLy8ki18JG1CRTljCKIBdylCOq69DMGZlH1XtGNcANo
	 mYAya4rER+6eHOUa+AqrFnKli6DcpxouigQGhgXJtTlA83GCKFi6xugkb0MijdqRK5uUE
	 5NBZN4Wga9W4mezKWLuh0nkuu/YectbTwXhdzSBah3w9kMDmy60iSYW0g5mnkMhG9tUw7
	 EwqMA4WUgqQ0M6in4LivxzOA6h03b7SRy4MV54G8z70Gkyhr97Qv3BCWPMQxxq6O0ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333761;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KVHQr3ejAxd8BZxTyCfBsKTivQsVEQCukedPezLIdNw=;
	b=3wF89ynk8f5Q0nHhWz0ZO6uo+zfjxcIqacc83wGHKQmHVnL+yPCQ5hP3REkFOBzRcmf1
	 sk/D8OJfgyhXWtVaLfEDQv3VPa2DGqcjIILr5oykccfXqgpxcsRO99OaxyJesNZe7KYZM
	 F427IfD3ZL5/vRs36nWLTgsMYzeJbWdRZznK53i53tRPfNoFymIyup0EYgD5QiksQ++4R
	 cBOVMpL/dw1NKgAeD5lAHZgrBJx1JU/ISsE2qxcafDUn/LUgI3qaJOd4ny0e6C1QtSziF
	 ToJwszXvyYYOa6ZHIBv3GxB5e4bDe3xfyTidxpCXj+xwFNmTsogDe0yu4GzsGbfYsfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wgb5kwkj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D89D606A31D;
	Tue, 15 Dec 2026 11:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D89D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wgb5kwkj
Received: from localhost (unknown [IPv6:2a0a:edc0:0:701:a561:f886:2c7b:94d8])
	(Authenticated sender: fdi@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D0BDF201E6E;
	Tue, 15 Dec 2026 12:22:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333757;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KVHQr3ejAxd8BZxTyCfBsKTivQsVEQCukedPezLIdNw=;
	b=Wgb5kwkjM63mOEGHm/Hh7JtZeLAs0pCYj0VfmFtjaYtXSE56J6uMGGa/0Fn2+UqwopYDkI
	AbJUujDz/r7tQ8AllAmqy0aBqy99ShjFTzME/TLSBz2jvMM3xWAvmpiLgjDhsFnYSmOGKM
	faEUdbU1Vnn6b1CJIQQg1nrmKO8H4YcHJ/5D8l444kF11RS4RENu/FukynNHCDWyV9wosa
	9DZoqp7Zs+KVwGwNV7wr/6SevvQngUu7N02VtZE912jQRCGGhcLOSqF857n+9j7Z1+Epcd
	p0m9FozOXcitCIgw73lHBxvoX55fmxuDAY2ucOTLDrrVttxZTCDbRQqr5Wuteg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333757;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KVHQr3ejAxd8BZxTyCfBsKTivQsVEQCukedPezLIdNw=;
	b=EAeakhtbaeUM06uzfCAsxQfqaDUXVry43jgaPr6wj155aCHIfs/AU7PEPLvU0dAzWgWvSi
	rnK+dNlIb+gfaq8XpYcvXAAc3DcHofRFunE9B9nqdF+twSQ1meijrRggRsRL2YQ2nPrRjW
	mlzSUsHr/DZm60gVMlTCyzQp6jQjeUimaVaUTdRiIZhcMjSHbQWk7QaccfzQrYkmb40rhk
	b8qxkC3RqvXB4yyPgi3Vl7X50EjqXjso5UQUPvnzfZZr/qL5mzALDCc/Io1osZO/KsoUVe
	Tb1sP1PRhaptMLt8vJecUXHwcuHO2wV9ntBGCjImoXa3TpnaKU8dvLUC2d6oEQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=fdi@pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333757; a=rsa-sha256;
	cv=none;
	b=KI9QWzcK2HEPZKGlQzkAQCPdtwtKEWCdAcz6kp6r17cspl38+viZbA4rJ2WNTSBjICPHJP
	BgDbXY9mSzudz8tf1Uvvdkz1uwOAGDZuEBXjjOq/sg9fqMGDGwj1rnuSiFct2t+JCt1PUj
	8aDP1i5th4c5O2ZXYtWv9L2lDGJpLqmTvFXrTPC90MY7VHtvjKx6r3LI833MXWhbb7YERw
	Osr/k0S4rt/Gzzy2jDrM2SRsS9rJPUvqXT1Xq/A38q/sMf+HnMzEWar4sE5VZ+O+OZpC1l
	ib9AQVJecsmz/DWu8s2q5W0qgMYukGSr561dBrONpUV95+rsHxo5Sgpgjaaqhw==
From: Freimut Diener <f.diener@pengutronix.de>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ilpo =?utf-8?Q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Greg
 Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250_dw: Skip DMA setup when no DMA resources
 are described
In-Reply-To: <ax_QfJm-gOeSOhCJ@ashevche-desk.local>
References: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
 <ax_QfJm-gOeSOhCJ@ashevche-desk.local>
Date: Tue, 15 Dec 2026 12:22:37 +0100
Message-ID: <87mrq6u6te.fsf@theta.mail-host-address-is-not-set>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Andy,

Thanks for the review.

Andy Shevchenko <andriy.shevchenko@linux.intel.com> writes:
> On Mon, Dec 14, 2026 at 11:05:07AM +0100, Freimut Diener wrote:
>> The change also allows DMA setup for kernel console ports to be
>> skipped by omitting/deleting the DMA properties from their device
>> tree nodes, avoiding the following warning:
>> 
>>   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>
> No, this should stay as it deliberate action that user needs to be informed of.

This patch leaves the warning unchanged for console ports with DMA
resources described.

I've submitted an RFC to discuss whether omitting the DMA properties
at board level is appropriate for the designated serial console:

  https://lore.kernel.org/r/20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de

>> -	/* If we have a valid fifosize, try hooking up DMA */
>> -	if (p->fifosize) {
>> +	/* Skip DMA setup for DT devices without DMA resources */
>> +	if (p->fifosize && (!dev->of_node || device_property_present(dev, "dmas"))) {
>
> This looks like a hack. Can we avoid using specific firmware node type and
> property?

The DT-specific check was intended to respect the absence of the
optional dmas property without changing behaviour on other platforms.

I see the point about avoiding firmware-specific checks in the driver.
Looking at include/linux/dmaengine.h and the implementation of
dma_request_chan(), I could not find a generic API to check whether
DMA resources are described without requesting the channels.

Would you prefer extending the DMAengine API for this purpose,
or did you have a different approach in mind?

Best,
Freimut
