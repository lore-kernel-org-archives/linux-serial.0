Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942900;
	b=dD1JKrCQrLhNjJjDVs9kdlRIWl4m22bwjaknP+FUdMNC1ssUs3gge51bqC03hog5VSJS
	 qz5lL5Vcr69HAcoNS+SvoqljBQxFasZpmg3QY/fVPi0IAC2cm2KNgqAPkFNKNDfk1QkBk
	 gu7lTPSHv4bszE8Sav64gwXswt2aSB9Knh9HXLhsqLkTED9z2Y4O6B2gN7GUc/QAZ8ZVv
	 7LTP3mqEmEwfbFjGWn1/8sM1cDdoTNCiMxgOwWvZW3Qt+Iqg3822C3bAhwe7OjWxumFkS
	 2KMDEaNbutsHbBHRjf2bz7oDrZuEJ4XZdRDmqush/ncOw++6WUH9LA6zFl2z24dOOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JBQPxd5a5z/kYNdn0QVl+PCGmWEvYFo7npYd9laww2I=;
	b=bkLvtxWopZL/5GlNu1zqJA6HMXqtpo2qEToe0loXhM2InT136/+ThbK7C596oeGnCvKW
	 NSUX3WMhuVNd9Qd1eyRG9vnGe7sI9F629QhQW2JUyHYPLPkpz8EFZ935kMQ58nD2tEmKm
	 M1sNBEtU+pLCFtIfZlELtpfzX/6tOkr9c8B/PhC7ztrhOK0DpTgKRPPQPQFP5xvy85hWv
	 0tBbWVlbuCkr3Ea5EYkwDK8jTIPWfJ3902tWSPdvi/wJbe+VDKxX5vvZvrfPLM6Nzyz8+
	 X6wXpKNQavD3InKnyu49jlTMCjusaJEw1PVksWlCeFCAaMVEIIZiFPn8ynExN6NyXwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+ux1rz1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B225E606A31A;
	Tue, 22 Dec 2026 12:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+ux1rz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C561F000D9;
	Tue, 22 Dec 2026 12:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797942900;
	bh=JBQPxd5a5z/kYNdn0QVl+PCGmWEvYFo7npYd9laww2I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=z+ux1rz1iddzzSb+n01vjIYhSHe2PEjKg5hjhZv/9RglvJqqY8NYXCJc31O9JfGDC
	 DsD1qxfLfxSJuGA1f8twOn2a5D6wN84Ew4xT+4bPbgVsEnpjHBZh5bfjFvhzCN7QXh
	 E7gwvmgIJSsYxvOwBqoZDcm5aOCbJCMIoX7dhMIA=
Date: Tue, 22 Dec 2026 13:35:36 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: luob87709@gmail.com
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tty: n_gsm: serialize ioctl configuration paths with
 gsm->mutex
Message-ID: <2026122238-gentile-ream-12c4@gregkh>
References: <20261222115908.2620-1-luob87709@gmail.com>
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
In-Reply-To: <20261222115908.2620-1-luob87709@gmail.com>

On Tue, Dec 22, 2026 at 07:59:08PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> Commit 3c4f8333b582 ("tty: n_gsm: fix the UAF caused by race condition
> in gsm_cleanup_mux") established gsm->mutex to serialize DLCI lifecycle
> operations in gsm_cleanup_mux() and gsmtty_install().  However, the line
> discipline ioctl paths in gsmld_ioctl() were left unsynchronized:

Please no.  Go and read the archives for why you should never even
consider touching this file UNLESS you have the hardware to test it
with, AND have done so.  Please don't just run a LLM on it and expect it
to create anything that is worthwhile.  As the sashiko results show,
this didn't work at all.

sorry,

greg k-h
