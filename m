Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435861;
	b=Ril2AF2mHa1iisVVOFfC1Q1hZDVOTI9ART6WHduDc+o5GQ/tPaJ7Z7GIti+Ld2lKfNdz
	 2KImUkUMxqxa+GBRyuCr4d50SSsjdcHRtGCVW2wsgMegzGLT4DEgqvJQUNY1uUB4S/IIO
	 0ObKl0FmcZOV1rrgD0ZbZe0VEFdvrtw5/fy5cBYacm1A+UYMGH5oKHlM/OTyZfnmGPfU/
	 TJY4mhuY/0ROKkOdyj6j0i3ExrlhnalvM4l28uCzAE4c171a4yY/GhMPGER891hFCxNkT
	 dh/Rc6gyhwoWRjUJ5CGNOhxyiTx/QjqlHCXiMo+umePqtviCgxrSE1f8lLJgpOH/L4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435861;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qTyXSwa9cvYwMoHsL9udKsgwcCLZAiSem5zbdiylYTY=;
	b=U6ictisYfSpxKa4zC0DBoVwgDXUa23M7Dh/g8GV+Xi/jwRx520rRIwHpOSGfeYhv/RkV
	 g1g5/amOFBQRH96JBSLULoBy4hkZ53rbeuloW4bDeMW6tEdEduo3lA8lIRF7CZlloksAp
	 uLi4oUD07mI+tvZ+Shr7dJix5hVqz+ozwSiiJ58oYVFtk7QHmsSZrKNakERtcQmTvdSBG
	 oCHjvhMfDcWni6h2Zi/NfbLltUjzbuFkXSCSzQreaGZ5Uy0YQ19EbZ03L4ByrMMWnnD/j
	 2Z3cbLITUJpbs7WfrTjO+MrVej5wsY1gnSTuyhjJk3uXpReAkfpXo/kPcqn/0HGOyjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WWI7sCK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21FD606A322;
	Sat,  5 Dec 2026 01:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WWI7sCK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2431B1F0092B;
	Sat,  5 Dec 2026 01:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796435861;
	bh=qTyXSwa9cvYwMoHsL9udKsgwcCLZAiSem5zbdiylYTY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWI7sCK8d/OXeoetj8Hx/kFvvoou+k+CUK2GC/ESxfArt5ivp2zbKP/Uv4011dD2P
	 OwanPiMQ3nA0UGZvplVzkw2S2Y5a3SKYlXlLvtmME3xUFaz31YN3pr8UwksKuAmOhj
	 lLv2sigiwnyWMmA3R2ZnChQizLsnSBKmay7L+MpE=
Date: Sat, 5 Dec 2026 10:55:55 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Austin Schlegel <schlegelas@outlook.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-serial@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] serial: tegra: fix DMA descriptor use-after-free
 and stale completions
Message-ID: <2026120532-configure-bulginess-8202@gregkh>
References: <20261022-serial-tegra-dma-uaf-v3-0-129f6d67f673@outlook.com>
 <SA1PR20MB994539C2F59F5AA2DD008F3F89D14B2@SA1PR20MB994539.namprd20.prod.outlook.com>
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
In-Reply-To: <SA1PR20MB994539C2F59F5AA2DD008F3F89D14B2@SA1PR20MB994539.namprd20.prod.outlook.com>

On Thu, Dec 03, 2026 at 04:33:50PM -0500, Austin Schlegel wrote:
> Gentle ping on this series.

what series?  There is no context here.

What email client are you using that sent out a context-less message?

thanks,

greg k-h
