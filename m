Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267575;
	b=a8PwmJOoZxNkyNYJ2z0mejZUYV/H5FoRbKUkNvGoPhJrS0hThcF/EX68bLrHrBZgfE05
	 pxiPYsXsLH4xpkECA22cv8Sya9Rxx+zmftALZzm5D64E5rqAyh01ZoE8pFsbKyD6e+Nov
	 kQcSO15ySB9TuYfY34xpEu5x0i6jdiAvK610v0x9i+gO0/lAmy/NbBZupCuUDMiUvMQU7
	 Ai5+MvNRtieA1mJur8I7kYN5y/dGOE8JPtfNgjaeEUDVp7qfTdXPWh1VFFVmMUEXPI5DD
	 nrNle3Vo6HvdP43nZtKNH8Wrf3ncs+lQPnNqaWcwv1O6x/5BITTnaa0vfkEnIHD/i/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yMEu5Xkmcmvx53pzmMIzSfZbPUnnY+DboCCNOgfUAPU=;
	b=ITH1xa8yCk20+StDWNsdTKE2wr7PvJQBrLsi+PcBMgLLt+upKvhiEmYp8TnSMq9G6Xep
	 jWHRrc0Rs0c+KyY+qvsM3L9IEz9b8XTDyqw++l5S8OA5yN6eJBtomp1GGTQRNiuuNXsq1
	 JxGPihEuIs/JDLqwWhk18gWuW09OZ8kHildqln6ws2HNWwFgUsS82I6kaP6RfwU9lqjHm
	 LE4txrO45IK6oawXOJ5UG3EWeYrRgxWSqGT2qbM3mxUV6sW8HQaCGcP5GDY50lXSi3eWk
	 2KgMd/lLbz/6BO0Po/kSAq2iqull0Lh6l16O8v+QUEogJ/Q+5WHGk73TJp8i7yCTa8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kyQMG/mZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7E8606A33A;
	Mon, 14 Dec 2026 16:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kyQMG/mZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32CE1F0157A;
	Mon, 14 Dec 2026 16:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267575;
	bh=yMEu5Xkmcmvx53pzmMIzSfZbPUnnY+DboCCNOgfUAPU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kyQMG/mZjm+OWl4D258MgrHN9GOEV7guNsjGQTKqOY84ATJHoxiUaZ7BSGhvLk9sS
	 jRqeKWNLAi45R4HYlKzy1ItjzmIxXcoRLMLkiFI/xGCVo+6861vAiuzDyjTHkxP7ae
	 7O1vtYCg5Uz38O6qzMnnA71ykG9QVpxya1mwFG/Y=
Date: Mon, 14 Dec 2026 17:42:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tapio Reijonen <tapio.reijonen@vaisala.com>
Cc: Jiri Slaby <jirislaby@kernel.org>, Johan Hovold <johan@kernel.org>,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH v3 0/2] serial: core: two fixes for the port removal path
Message-ID: <2026121443-emotion-statue-86d0@gregkh>
References: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>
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
In-Reply-To: <20261116-serial-core-remove-deadlock-v3-0-899237225221@vaisala.com>

On Mon, Nov 16, 2026 at 08:06:27AM +0000, Tapio Reijonen wrote:
> Two fixes in serial_core_remove_one_port() and its reference counting.
> 
> Patch 1 fixes a deadlock between port removal and a tcdrain() in
> flight, present since 8ca59f7baee7 ("serial: fix ioctl hangup race").
> Patch 2 fixes a read of the port after its last reference was dropped,
> found by review of the same path and not reproduced.
> 
> Reproduced on a MAX14830 (max310x) board, on v7.4-rc1 plus the board
> support, by unbinding the driver while four processes drained a few
> kilobytes each at 300 baud: the first unbind never returned, and the
> hung-task detector reported the unbind in wait_event() and a drain in
> mutex_lock(), with the drain "blocked on a mutex likely owned by" the
> unbind; a power cycle was needed. With the two patches the same test
> completed 46 of 46 unbinds with blocked tcdrain() waiters, each unbind
> taking 2 to 3.5 s, the time for the drains to be hung up. A two-hour
> soak with lockdep and kmemleak enabled, 1472 unbind and rebind cycles
> every 3 s while other ports of the same driver carried full traffic,
> completed with nothing reported. The change is independent of the
> driver: it only moves the wait for the reference holders out from under
> the mutex those holders need.

unbinding a driver from a device like this is a root-only thing, so I
need to see some real reports of real systems and workloads that hit
this to justify this being accepted, sorry.

Please feel free to resubmit if that ever happens.

thanks,

greg k-h-
