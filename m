Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431752;
	b=hIOtDN3zExKGPE52kZyAOkRjUdgsWOCr0xCj0T1ucNDZTlFCVLbZ8o6yu4MVo4yb1ye7
	 eHwzS3bchtAgmkNTSYjReaeKETqvR2v/bzCc9vAVVSvK2NdDhdbwNCZxkKIMRiMK+9JAG
	 Byg3wmG6WpM+TortGs4uHZJXMQWpBug/rlwJ3yZtBUNSG3b+EEsTBKrHY2/K2OMt5hiVH
	 4V2H30JTCC+rU7xDANtJHlWGPXDNhDa3iBUW7TlhGorvNG2NCw2HSOPY68e9DLYavD891
	 QBVH7SijlZzHNwCYEjTrt+fLQGuZ04YJSjum0OECL0ddM3XNZ8fmodL7FfWHPLDba+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=my/jriA19tk6TOie1nczyzDpybGv3Exi++QMPfdnlDQ=;
	b=vDFlkBCQj5aI7SXKG/0T0p07QdOX7PAXdQofAqSZoX28GW0XJEUBnx/+iL5N1D7C3V0z
	 5w2Yu2OBJej/Kok+z+BjRaxLdvZJSsumX5Wf2LXRbQ8P4pkfddE5k1BH9WWVle7iji2vg
	 SG97odv2KMOE9bUKDLG40sWoBFeg3N2ELW5ZSw4e+lEra9nWUYVo3AAJAq1W02tl2VxxE
	 FpqDTyMBcXTJy74BzHZAK9SqHgSFl/R6qyVwnyR3KzCt046hWAcod944S//RI0Ry1fuGX
	 +56plNRr1to7jI0XVwnUSHTzv9mbhkjlwCFrErGqY7sgT1Tlx5lCkZCoifIfLRAQwhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="U4w/pD5U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88820606A31D;
	Wed, 16 Dec 2026 14:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U4w/pD5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8641F01568;
	Wed, 16 Dec 2026 14:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797431752;
	bh=my/jriA19tk6TOie1nczyzDpybGv3Exi++QMPfdnlDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U4w/pD5UQQRgCBRuGki+t/dwO7CnYiauJhdXgu2K48oaxhpPDgJ7BGXmZ8rgNoK5G
	 sXC/JsJfOuHiYIscIVaaKQjYJZ3nZDsw8N7o6b2GAddL1B8Rr1YSqR0agtsgcEapmK
	 VEqVYAVrCTQgic+y0L+9lavWg1rFNm/c8p3zqKYg=
Date: Wed, 16 Dec 2026 15:33:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev,
	linux-serial@vger.kernel.org
Subject: Re: [tty:tty-testing 66/71] drivers/tty/n_hdlc.c:544:21: error:
 'file' undeclared
Message-ID: <2026121602-snowbird-chunk-35cb@gregkh>
References: <20261215145420.JNOhxbB4-lkp@intel.com>
 <2026121612-italics-colonial-8e39@gregkh>
 <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>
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
In-Reply-To: <749267d3-e88e-424b-98c7-b62c130c58dd@kernel.dk>

On Wed, Dec 16, 2026 at 07:10:00AM -0700, Jens Axboe wrote:
> On 12/16/26 12:33 AM, Greg Kroah-Hartman wrote:
> > On Tue, Dec 15, 2026 at 03:03:53PM +0100, kernel test robot wrote:
> >> Hi Jens,
> >>
> >> FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.
> >>
> >> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
> >> head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
> >> commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
> >> config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
> >> compiler: sparc64-linux-gcc (GCC) 8.5.0
> >> smatch: v0.5.0-9187-g5189e3fb
> >> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)
> >>
> >> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> >> the same patch/commit), kindly add following tags
> >> | Reported-by: kernel test robot <lkp@intel.com>
> >> | Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/
> >>
> >> All errors (new ones prefixed by >>):
> >>
> >>    drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
> >>>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
> >>       if (tty_hung_up_p(file)) {
> >>                         ^~~~
> >>    drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in
> > 
> > Yeah, this is a real breakage, let me go fix it up...
> 
> Where did the breakage come from? Just curious if it was my end, it was
> all compiled and tested. But if it was from me, want to ensure I catch
> it going forward. Or was it a merge time related thing?

Maybe?  I don't know, there's been lots of changes in the tty tree
recently.  I just merged the one line fix in with your patch, not a
problem.

thanks,

greg k-h
