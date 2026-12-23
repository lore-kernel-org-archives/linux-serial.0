Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990843;
	b=fhNqkCFIr+rN2x5h7hkXahjr+9FdYsl+fKigNGBJrQaLe8SJZiEr8hYBTspRkpILsFKC
	 3SH4Gu+W2dAiHLRIsf0euyKakodEK1EHN6dzegZhcfmKlfVQ2Yb0bJaOw/O8VDq3fFLhq
	 9e13SeugWg54xLgTNFaX2HFPKlvAaLSe//p68AWlFsUaE3a6LfuIB3UQjQGf5yZQToEj2
	 Yc3Ual8nbu1f7kpUCdpNhI5WMo/gmmYXyU2HDrOIJYmWZfMEIZ8bxf+qjoBWBEWsKbINl
	 w4FseklpMJJ75XxhGhE6qsG5KmUtskoXTbTQN39ovQvRGvE8tDpNzSpQHegN7sh402g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990843;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=byS/QfFiJqX2kPH4AyO1KIlEUnKTPb1IHJ/YOxAa2Uc=;
	b=34uR6RhkA32A6a5hrR6jDTCtnAS8gwA7bo5V4N+s/PBkx2s2NbiekKLW3lYycK4Q5vgy
	 NV8ukhfZRekCU+4zIhDOf1Vgf5yE85Tf2Jtl4PNjpOazifOx5b/n+xsWux3acH7BOC9pH
	 yo0YjX4Hhfg8ow3Gr2Wv55T2qwODClp4//Ulivd0xHsAaSF85G9abEBdE/+gGXX7YHymg
	 Z0Lv91aBBwakz4BAQ+maLLZEhALs3wirMJsl4K08DNcXKcVzr+u288pI3Ejt1nTaY4XnT
	 nATNcQE7IAi3BbCHM2qUbIS7OFJoNnlsfsnHzVXWHWNde+FHc8fHS6PI7VLLr0E+rsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A588606A689;
	Wed, 23 Dec 2026 01:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCjhLaTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1DF1F000DB;
	Wed, 23 Dec 2026 01:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990843;
	bh=byS/QfFiJqX2kPH4AyO1KIlEUnKTPb1IHJ/YOxAa2Uc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YCjhLaTYrV5kzLIO9fRjYQKGy8KJblzavSrZEBz0LtYSC01xBCdj1APshvMo0sTip
	 tRHjS3HMtpxPi2+WJLY4Kmg0dH/IhnNEB1w53DvXF8rKC1UdVHDKx6F56Cvby2SMuQ
	 eJSq3ig5iPni0KPkAOhE2X+jxaIYgjW5mv1rfOerelAI1+wIVv7DxopZtNi9Q/leIG
	 cPkRT/h+n+UkSlc4Apii5+1ggT/k49wbAqV9hSEdiWhaQGT/qlQej41Kvl19wIZKCi
	 A2OBnWz0rCMHhjaRvnHgw9VAW2Zq9O/CLGrfgTmcqok4SJDmXq0mVt/cM81mF4Pour
	 3tFIk810pY62A==
Date: Tue, 22 Dec 2026 17:54:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Yuho Choi <oss.patchbox@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
    Jiri Slaby <jirislaby@kernel.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-serial@vger.kernel.org, 
    linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hvc/xen: End foreign access to the ring page on
 disconnect
In-Reply-To: <20261222011206.1115572-2-oss.patchbox@gmail.com>
Message-ID: <ef2533c2-e234-c45a-cac6-7be550287f75@kernel.org>
References: <20261222011206.1115572-2-oss.patchbox@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 22 Dec 2026, Yuho Choi wrote:
> xencons_disconnect_backend() puts the ring grant reference back on the
> free list with gnttab_free_grant_references() but never revokes it. The
> backend keeps access to the page after xencons_free() frees it, and a
> sysfs unbind frees the page while the backend still has it mapped.
> 
> Use gnttab_end_foreign_access(), which revokes the grant and, if the
> backend still maps the page, keeps a page reference until it unmaps.
> 
> Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

