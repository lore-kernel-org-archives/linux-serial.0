Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385763;
	b=GUdXqVzNJ8Dd8dhYSOlNX3Tdk/5TO1X+n1bWerxKpyZVwpVQ8/x+0WuVMZ7NZ63u83p5
	 qPtX+7T5mCimzRqv54GA+Flc1gjI7Z7HqKmzuRVLXHN85Vj7fnoaWfKMFDXmfmmRTVMeR
	 uvuDBfHPiy/q+A1L/IVnotic0cO7JXdqxi2oS1MFEfUNI7Q0E9iGeDGmVrNlXHVKnzJ3h
	 CtmmwUVIYaPtPaftfp/u2jKaPA/i4HewRoXRrBxqFuMy7+svO02nbsY5VJFKhwHxuMfz2
	 pnrkG/t0hMA1M/+AeY/wHmQ3OtlX6/8Kbw5KiFvVhTEqCMc9R17MD+8GnoTsJ47JZSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385763;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JDoY4u3Xlvw28vB/Z1yiNek++P8/evgvadfPiXKxgHw=;
	b=cBeNkxheG0ejqimsRrkXY8JqpSp5ho5tZP+EmAFN1101nfoykH4WpwXFMDv+vHT8t4hW
	 2cG1+XKbPYr7QsE8gjZTpuje2c6PzsR0HOynAV4zYj8ybwYZlx1SUflZNs+Vz7ajU6ccQ
	 mudMumBE3wn63ahjJiY0SP8RBmYhjrWEq0i+JVuJayJ+V/OQD9KR07MUUI5L6sFE8wRao
	 wZJ565WQuWo5F55X82BMPH5joVRowJ1FpoWsjLpF+nVIn/6Vxer4oY/wAQBO6Gz5zfSX+
	 5FpGL8KJo54daV7vFrSmhILBY19E6hqCsPN/WFi6qYgfnmLO2zihcPZIDNHmCuP4dAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NSM7uI5Q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="i/mICEQU";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DE0606A32C;
	Fri,  4 Dec 2026 12:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NSM7uI5Q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=i/mICEQU
Date: Fri, 4 Dec 2026 13:02:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796385760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JDoY4u3Xlvw28vB/Z1yiNek++P8/evgvadfPiXKxgHw=;
	b=NSM7uI5Q+i+gIT/cg468uXzo3zq4460YpqnEVLLIjqZ3us0wclTzSNMuXxaFjUkK1DTXc7
	F3ow1qfyctcgSDwYrVRydc4xJBOsOqBUiC82GpSiLBuLAVy+h4ozDwBuZfQrrsvjWotIAe
	HIipIXwjpKQKWKr74/YsqGXfN1yygdEwfkkSlZlbLt7NOkPfvh+cU+Lq5iCbVJvRQ8LO6O
	2+8hi4/nBGUkHammLILVGCZ3NmWOrGE8bIoSt+amxolAdVvB66D014nsa2g5ehqAzTcejj
	BPP7rF/BCmzUCdrnRa5/YwQbE5F94Uhi6LunH9EqU9+fw6cI+3tBgHVGZcUI7g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796385760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JDoY4u3Xlvw28vB/Z1yiNek++P8/evgvadfPiXKxgHw=;
	b=i/mICEQU2wx6R6SPQrBlidGl00hI+YwwFwzcJIcboYUCMvzgg69dMiS4Ig8RbfVFaolpVB
	h7JXLxfrFTXUu7BQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Dave Hansen <dave.hansen@intel.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Kees Cook <kees+treewide@kernel.org>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Yi xin Zhu <yzhu@maxlinear.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
Message-ID: <20261204120238.1mXwomoY@linutronix.de>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
 <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
 <c106be31-44cc-43c6-a7fb-0941ca52f7f1@intel.com>
 <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <c4d4fa75-6b96-4240-aefc-afc16ccb5f14@app.fastmail.com>

On 2026-12-04 11:35:28 [+0100], Arnd Bergmann wrote:
> On Thu, Dec 3, 2026, at 16:17, Dave Hansen wrote:
> > On 12/3/26 07:06, Krzysztof Kozlowski wrote:
> >>> I honestly don't have a strong feeling about it either way. Grepping
> >>> shows only one other existing .dts file in arch/x86 and it's from 2010,
> >>> so ancient history:
> >>>
> >>> 	arch/x86/platform/ce4100/falconfalls.dts
> >>
> >> Thanks for pointing this - it should be moved to the same place, e.g.
> >> arch/x86/boot/dts... or this code here should be moved to
> >> arch/x86/platform/. The first option is however more common across
> >> entire kernel.
> >
> > Are we asking Daniel to move it, and then basically follow the pattern
> > that X86_INTEL_CE uses?
> 
> We could also consider removing Sodaville/CE4100 altogether.
> I looked at the platform a while ago while doing some patches for its
> serial port and noticed that it was never actively maintained after
> the initial merge and support for Groveland/CE4200 follow-up
> never got merged. The later Evansport/CE5300 is a PC-style platform
> rather than using fdt.

I've been told by some folks that they (at the time) use "forks" of
Sodaville and are glad to have device-tree support on x86. Also others
(unrelated to Sodaville) mentioned they use DT for their own designs.
So maybe keep the device-tree support on x86 since there might be usage.

>     Arnd

Sebastian
