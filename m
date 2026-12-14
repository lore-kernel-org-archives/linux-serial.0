Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266161;
	b=4dggOPK8QscKLE/mJRg8FAUJG2s4uq6Sfe0WPySaHnU6KjazLHo9/+RI7P+m26VsAl3i
	 n7mJgfndSurMOgc31RkBCuMMYeDaNHiRkQUofoNpCRhbnIYO+JkVUM4iuUrdr48vORSw1
	 /nFeYnCqwYkaiMPEGqZRJjNThm+DGi5TSRPZMu1x1kAZ1cka6Me7pf7Z6RpBDgVkFZgoR
	 EmvNRHNUJpBfCDrCpCw5QASUpn54qumLjDAd82T0iBFR/xNToTWnnOpdfOe/6ZmwNZuge
	 jYZpeWTnfKBi1VwnzVN2hHEXcruZFX5rj4ewbnSyrKHEpjKy+sauajbyYO+YBlTkwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xKbiDp9BjN2YDygbnIk9+HWI8+W9j4XOyK0wemHSysw=;
	b=5bsPOVSmogro+JCSSbz9wpf9l+4S91AKRAr0Or2oOVPMnhBtqHgIVMTngnSGpiOH4M6z
	 oYGpDDiRY6bB03F/zzc5nzKTtTbLVEgX+7ZifbTAFrodCyLBHXKWeyGdVfInkmQ3Zc3ZH
	 1dNxD71zfLLWokxOZDBn30i0kNclbrcNT6flf/U8qr0UveLNBoFH+cPqOdWTNCErcovoF
	 1SgjD5ztGPIrGvnfB1hPBQVRec6nuIjpx8vzZL60R10ZEv4+iPskEwkQj3S+mTuh1NVs4
	 ZzlgP1+eyzyOJ/4cl1nGC+Phm/+ef8qGrY69T4ttggVt/DC8YFDVhTah5ZfgtEodwNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeaQ8P0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12217606A31D;
	Mon, 14 Dec 2026 16:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZeaQ8P0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29971F00936;
	Mon, 14 Dec 2026 16:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797266160;
	bh=xKbiDp9BjN2YDygbnIk9+HWI8+W9j4XOyK0wemHSysw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZeaQ8P0EZM9jasdlvoseSZwXCmXYYr9v7yhSq/+Cat5+m4OgfGxc9tie2OY1SDeJc
	 KTjOx2ltfkuMMKRxgtL4rUBGrkoQEI/7QkIRKFbhxHIfFsAh+gbny0xo4SZUKSbudA
	 FLiypCAf2CiQZh4PxpyzRyzV3xCaF+DiKw0jTceg=
Date: Mon, 14 Dec 2026 17:29:05 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Igor Velkov <iav@iav.lv>
Cc: sashiko-reviews@lists.linux.dev, Jiri Slaby <jirislaby@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] serial: meson: Restore the port after hibernation
Message-ID: <2026121445-linguini-book-fc32@gregkh>
References: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
 <sashiko-outbox-267213@kernel.org>
 <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>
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
In-Reply-To: <20261213-re-sashiko-meson-uart-pm-v1@iav.lv>

On Sun, Dec 13, 2026 at 09:46:56PM +0000, Igor Velkov wrote:
> 1 (startup() before the line settings): the serial core uses the same
> order on every open, uart_port_startup() calls startup() and then
> uart_change_line_settings(), and startup() set TX_INT_EN before this
> patch. Not changed here.
> 
> 2 (clocks): pclk, xtal and baud stay enabled, as before. The kernel that
> loads the image enables them when it probes the UART. Gating them in
> suspend is a separate change.
> 
> 3 (TX after a restore with no_console_suspend): right, the core skips
> start_tx() there; queued bytes go out with the next write. Not changed
> here.
> 
> 4 (start_rx() on a closed console): right. v2 will touch AML_UART_MISC
> and RX_INT_EN only for an initialized port, and reset the RX FIFO and
> clear the error bits before enabling the interrupt.
> 
> 5 (TX_EN): only startup() and the console setup write it, and nothing
> clears it; it read 1 after every restore here. Not changed.
> 

This email makes no sense at all to me, always use proper context and do
not let a LLM send emails on your behalf :(
