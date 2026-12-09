Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830257;
	b=roy9G9xTyShajDM+TIVxlaW04OjZ25sSWI2sPlpi8MPWEq1K386cuQjbQqZfwCe59f1K
	 MLUfTfSWIaL5vfJ/VZwsnj00W+STZ9tklXABI4Pxog1sNClrTAVdo/zoMrY1/HOIuSsYP
	 p7m3EpIuO+86g0zi0Cy0eg7RvG+kHtD8S0Icfy58khJRfoIfmh6xeSmR7/yOmwV9L1Msl
	 42xyrZhd60C4KohCuzyVWBwWdRLsLXAjZtgvvRcXnCmiAEmpZ5Gl7de4ajQ6FUc2zHi9U
	 xXQppJniLdsiXUWwV0EwwR6iEz6knKmVtpyTCzXNhlZqdGByXgb1E/E7IztOtx1wE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830257;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=qM8a3tC/75+WXVoIj8LzTAl0Z31Z2BvOdqeIePSVpj0=;
	b=yking4HXvpSk3bsY9aIU4iJ8XXKNP61nJaJbYjtEJWXO3JBcJk9idUwEIw+uvwtiYqeV
	 jy3YOld7My82WQSORZhkim806CX70eSiK9sYlpWgGOklzEUp3GYVyVz/8L+quYNHa4iYQ
	 RGSvOcj3d2qVvoPlBz2moUHOmrvRYDCT+WaHLQSS+m+bQPB2IrBiqVdeMyYSRbekuCkZo
	 4AVTIZPBOcttXk8Vopg1dsNuJg52NjCf5a998nj5QzXE0J7+kdAaijULa+6SPRFHT/bCR
	 1JOWzKhlH4yGiC5alqzVUk0CT0fAiYOxOAi15HZnoaHl9RpxqK97m3neck6HEvMFQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=V2sdn+YU;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A8A606A32D;
	Wed,  9 Dec 2026 15:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=V2sdn+YU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=qM8a3tC/75+WXVoIj8LzTAl0Z31Z2BvOdqeIePSVpj0=; b=V2sdn+YUQqfVdmzIdz2tvkTAsO
	vc6qWG6BcPtbEpQEludKXG3bHETiQ9KxRNQtUlrGM767lLokCojZs8ZYaxcKvM5RiQhEsvyJaeo2A
	mZL025+HcKClGYZJ0NPGnl9J4dvj8zO/AJEawmMGkqn28u3FmO5JRAZi5X9C0Q/7g7vU=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xbJd8-000000008Gm-1Inx;
	Wed, 09 Dec 2026 10:30:54 -0500
Date: Wed, 9 Dec 2026 10:30:57 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: max310x: simplify clock management with
 devm_clk_get_optional_enabled()
Message-Id: <20261209103057.34684bfb770d419504bf84b4@hugovil.com>
In-Reply-To: <d26bb148-d1ee-478d-bd30-e8e5c1cd51f2@vaisala.com>
References: <20261202162824.34779-1-hugo@hugovil.com>
	<d26bb148-d1ee-478d-bd30-e8e5c1cd51f2@vaisala.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam_score: -2.0
X-Spam_bar: --

Hi Tapio,

On Sun, 6 Dec 2026 09:39:59 +0200
Tapio Reijonen <tapio.reijonen@vaisala.com> wrote:

> On 12/2/26 18:28, Hugo Villeneuve wrote:
> > -out_clk:
> > -	clk_disable_unprepare(s->clk);
> > -
> >  	return ret;
> >  }
> 
> Hi Hugo,
> 
> This overlaps with patches of mine that are on the list, so two notes.
> 
> The use-after-free in max310x_remove() that the Sashiko reply to this
> patch points at is what patch 1/3 of this series fixes:
> 
>   [PATCH 0/3] serial: max310x: teardown ordering and CTS locking fixes
>   <20261120-max310x-teardown-fixes-v1-0-eb52c8b612df@vaisala.com>

Good.

> 
> Patches 1/3 and 2/3 of it change the same lines as this patch: the end
> of max310x_remove() and the error exits of max310x_probe(), where 2/3
> sends the exits that come before any port is registered to out_clk.
> Patch 1/7 of
> 
>   [PATCH 0/7] serial: core: Power the line transceiver with the port
>   <20261111-serial-transceiver-supply-v1-0-40bad0f912f2@vaisala.com>
> 
> adds two more jumps to out_clk. It applies on top of this patch, but
> does not build then, as the label is gone.
> 
> With the clock managed by devm those jumps become plain returns, so
> the rebase is small in either order. If this patch is applied first I
> rebase both series on it.

Ok.

> 
> The change itself looks right to me: the clock is now released by
> devres after remove() has returned, and after the gpiochip and the
> interrupt, which were requested later in probe.
> 
> Reviewed-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
> 
> If you have time to look at the teardown series, a review would be
> very welcome.

Ok, I'll have a look at it.

Hugo.
