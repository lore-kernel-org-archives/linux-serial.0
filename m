Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406505;
	b=CmDVPCOEJS5z2ngzDwZVBmJSlEkR1qwI9ZWTSd7QkdB0kZdDd5lyGZvGMPEYwPpna87u
	 V+NkjTr1dPCxWgVVqe4HjVYHPBJPP6IR3W1G5EmzyewbqcfHhFdxpWF4ige4dMK+ePwLL
	 gEVxQb08P/YGCpR7Ux9mEtmS75hFmDq1A/2FtNwaLm9KP3McVpeLJUfAgbaw24NUSpTKW
	 4J/s/dG71C8zb9Jf1VK0yrVlUzEAB0FpPIY2rvaMCQCQLQX82pcht56bZ/vtpWDgFop0I
	 XDtlggACA6MwDkIBNfIpxBS/UtaTlSPpx6K+xGitPWUsHQWQh4QRrH8PVHH8n1lmEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qLg2wJ0+U9t6ZXl3NQ6rXcyBkO95vvLyj+CCQ1fFud4=;
	b=XyGjaiptwWIUj0KFNkV+Z6GGSep09ZYDIWWPswZd3XF3c4WesyyGWGHceoI9HzB9MhqO
	 Fu/tRp/kMIwUH3MoAy+zcNZQsEzHrcZVnJu2EElzznkIZN7g6a0GVqbVTTUeZo3LYMPhc
	 LH6wr0nS/bYvAtmck5s3IwHfbMxxh4TK4KE4kRbXPqMQXFG6X/Hg8pUMmhIG3LhIJT0Xg
	 +tblx0lHOXbEQz1jV09/z7qWiuwE5BdgAdR75q2hnu2pUT2WhirC0MUAkjwRPxxDtlDNq
	 kUzilH/EO/x1RAXUljgye1CxnLHa8OhgD4bk7sQ+ILD++KOyPSGXqHgdQBoKSEeSesw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UOSeZQ+2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC0606A31D;
	Wed, 16 Dec 2026 07:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UOSeZQ+2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7914A1F00936;
	Wed, 16 Dec 2026 07:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797406505;
	bh=qLg2wJ0+U9t6ZXl3NQ6rXcyBkO95vvLyj+CCQ1fFud4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UOSeZQ+2xu3ZXTqrVe1vEeA48inc4ZvHe1AT0HhXijMwf8zuE0Aw1iAx/XSKmTCu7
	 dpzKFeSjlCM95eqOS586HM/D0S5mrwls1qLC3PoRzl7tlYtBdfiCnqzh6cfHWdOB15
	 lVe9UZrIXEHNIjV3pGslclEpJiN5imNhCwDkYKV4=
Date: Wed, 16 Dec 2026 08:33:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: kernel test robot <lkp@intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, oe-kbuild-all@lists.linux.dev,
	linux-serial@vger.kernel.org
Subject: Re: [tty:tty-testing 66/71] drivers/tty/n_hdlc.c:544:21: error:
 'file' undeclared
Message-ID: <2026121612-italics-colonial-8e39@gregkh>
References: <20261215145420.JNOhxbB4-lkp@intel.com>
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
In-Reply-To: <20261215145420.JNOhxbB4-lkp@intel.com>

On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
> Hi Jens,
> 
> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
> compiler: sparc64-linux-gcc (GCC) 8.5.0
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
> >> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
>       if (tty_hung_up_p(file)) {
>                         ^~~~
>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in

Yeah, this is a real breakage, let me go fix it up...
