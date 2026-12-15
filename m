Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337463;
	b=TF8Acndu4S/3rHMOgI4qqDbW/MOtvsBLjdExkg4KfGAyglCwgJZgx9vJk+vIeAUWK+Yn
	 nYq2NRVv9OLyaUCLdadkTVwKth6CsMZ8Bzhus/0Oh4WYMEAp1PuNTr9Ci0KYzgMpzfh/0
	 +B1u0i88To7c1xat8f5ru7W75bKomWxhFqAmZzX65gy0OvHc1I3bAuEvTRRwvB5gzMy7u
	 lN3nj0Xr4e3TXC61oZ8tQ0ZKdlEV4EfCqDpN3ipYNxEfJkGd5tvnALcLeoJJretWNdKWr
	 o1ncMPynvwbywf8C+cf9+KR1UahA5MmxK+IOYIOHh3StMczWx5vNOaG9F/C/MwOU5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wSRNvySXr9lD1agjOd/nbon3ZGsOwMzOlLBYz7+JnQE=;
	b=CRpPKZa+hAd7n4ClIcgfIOPBMLnbGXOTWfysxWhW7Y0/0XKYKoAh4RHAW1JpIrfegla1
	 P9kK2ZGWxWoQhLaMbefp8Ked9KTSI7h1i4bphvpvnvzGfUHY9wZTBIldbNS12dSHb8vXq
	 CNyzOQe5p6nkth1mtC3tLmeZCXCaVFPxgVFmC0mtbhl+hhW6ue/0dzyLpDMBmKbYH2FP2
	 Nqr7S800OQaDf1z2D7Fwbooc1ZWtFVZOj62fFAivSmzn8KYbRfRTVgbNU0fY6+T7lTM+M
	 ywPuCND1FiCHNykawM+lb0oDRetlqfUM8jREPeRugpsahBwU0mbm7givcdi8xZ2Lihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVZTWzyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035D7606A31D;
	Tue, 15 Dec 2026 12:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KVZTWzyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390611F00936;
	Tue, 15 Dec 2026 12:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797337462;
	bh=wSRNvySXr9lD1agjOd/nbon3ZGsOwMzOlLBYz7+JnQE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KVZTWzyxGww6csXV7inMsJLipUye5w9VMaE9TUPEThope62MdRVuWdWgl226buZUc
	 7NVfDVciE9qzWdLQGabTTH3Mhyg7+wU6zQ9HZvkxyiprLq9Wx72LQlg3Tl6uKDW6H5
	 5juK8JuhAO+r85Xz5TN97vGWn9Vos//YQHWP6sBM=
Date: Tue, 15 Dec 2026 13:20:42 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Jiri Slaby <jirislaby@kernel.org>,
	Peter Hurley <peter@hurleysoftware.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] tty: do not drop hangups during reopen
Message-ID: <2026121525-kindling-dowry-52ef@gregkh>
References: <20261130161204.5003-1-25031212351@stu.xidian.edu.cn>
 <ayEe9VnG86A1EmLA@hovoldconsulting.com>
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
In-Reply-To: <ayEe9VnG86A1EmLA@hovoldconsulting.com>

On Tue, Dec 15, 2026 at 12:05:25PM +0100, Johan Hovold wrote:
> On Tue, Dec 01, 2026 at 12:12:04AM +0800, YuanZhe Liu wrote:
> > TTY_HUPPED is only cleared after ->open() has returned.  A tty that is
> > reopened while still being referenced by another process therefore
> > remains marked as hung up for the duration of the new open, including
> > while a blocking open sleeps in tty_port_block_til_ready().
> > 
> > __tty_hangup() ignores hangup requests while TTY_HUPPED is set, so a
> > hangup (e.g. from USB disconnect) that races with such an open is
> > dropped: the line discipline and the new file reference are not hung up,
> > and the port remains initialised while the driver tears down its port
> > data.  The blocked open then calls into the driver with the port data
> > already gone.
> > 
> > Clear TTY_HUPPED when reopening the tty, while holding the tty lock, so
> > that a hangup racing with the open is not ignored and the line
> > discipline and file references are hung up in one go.
> >
> > This was found while analysing a NULL-pointer dereference in
> > pl2303_dtr_rts() on USB disconnect.  Only compile-tested on x86_64.
> > 
> > Fixes: d4855e1fc03c ("tty: Reset hupped state on open")
> 
> You should also have:
> 
> Fixes: cb50e5235b8a ("tty: Only hangup once")
> 
> for the commit that introduced this particular issue.
> 
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> > Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> > Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> > Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> > Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> 
> This looks correct, and I have reproduced the issue and can confirm that
> the patch fixes it:
> 
> Reviewed-by: Johan Hovold <johan@kernel.org>
> Tested-by: Johan Hovold <johan@kernel.org>

I just ignore all patch submissions by this "author" as they obviously
aren't ever responding to anything :(
