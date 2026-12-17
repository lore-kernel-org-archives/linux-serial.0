Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526012;
	b=oiMQ54qfcNssruCSxCSsGm3TjnhkF4f7hfUp1wxFOWXrWNzDskUCUPqheRwCfm5nxJuo
	 RLNaYBpsBcLSqxxGMuSfMjJqQndpazAxfs4NMsx/5L1Lj8l93Hf028wShPwNM8UrtZrEb
	 l193j2hhSzY9OLvQBQetEMaHgG0Mb6r+vqFcdmYvd2FePPHad61IffHqdPLSbZdNyb4lo
	 3M8OyvN90YCgjPkz1ZiuYBfQdQFG+U+kSosS+KgIYvj6yvVks+BAuVjHxaNoZkkzA1Ksb
	 1yojJkeFyvKixhF0MtkqiS8EzXlKFVMQtozFDskaZKrApZgCsfUIuXWdPKm1FhYQGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ATTfK7z4pC7fUbNbjPqtcVxNeFAQmPoFhGYLxF+PYfc=;
	b=NMPRqetKAAcmrfcG13bliuPR6UwzWgqb2ZjW8JyV7xqQFjDXNg7Tc4Edk1qU/Hm0seRh
	 PCVIzng5/7hsIu+V+WgLyaHy/ftdJ9dwYH3avCEQQ54jdGubVIHrUsjLZoqVm9xAkjRc4
	 Z6Tc8WwsPH7Dr7Wv0wx4rObZq/J+XDqPzj+u7GSOMZxmruXfEj92T4RAVMsmgZUkW/dra
	 oSPLDxSx9rup8mXcHxzGkPieWBPtsNtfw8U/VkhT461w9QAAGMTIJPF5e7pvuCgGZCjWK
	 CUC3wxnjATgoSkJ+wGOLu5ftdkhEwBUwBJwxa0bkoBvcI9C4iHDRCSfiSr3fjk9vxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ta5JJojL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55847606A31D;
	Thu, 17 Dec 2026 16:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ta5JJojL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D176B1F000DB;
	Thu, 17 Dec 2026 16:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526011;
	bh=ATTfK7z4pC7fUbNbjPqtcVxNeFAQmPoFhGYLxF+PYfc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ta5JJojL0jwP38Buh4wHQsup8GCK6CPNBE+UjzwJjzNmZ4HaDRQzQoox6iQKvECNf
	 8mavby4wDvurylDGmrcMeZNu9A80FdfAIHLDFOJVOOQXmoC1tDzcTkEJymU1J45Yac
	 Q9ysZW/pkcQaMih5ToH16szpIosHcY634eQjPRyw=
Date: Thu, 17 Dec 2026 17:46:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ferry Toth <ftoth@exalondelft.nl>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Tony Lindgren <tony@atomide.com>,
	"Matwey V. Kornilov" <matwey@sai.msu.ru>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Keeping <jkeeping@inmusicbrands.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and
 DMA handling
Message-ID: <2026121741-retake-shrewdly-8ae2@gregkh>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>

On Tue, Dec 15, 2026 at 07:26:37PM -0700, James Hilliard wrote:
> This series combines eight previously posted 8250 submissions and
> applies directly to tty-next.

Some did, some did not.  I've applied some of them, can you rebase and
resend the remaining ones?

thanks,

greg k-h
