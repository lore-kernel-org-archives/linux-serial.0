Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267589;
	b=hjHO+va3HOKz3JrZ1V+j4bDw+g5mowwPJPfYAUGNYz9fQGA4ab0jSYEgfxvAHKgjLew6
	 wOd6/iDpXYtRZ2MwsdnpasGHg66BQrXCzzp0j4a9fJ80hOmcLzquINRFmB5abGLlI3U/S
	 cXAZ2Xq4PQHPbrzYICmtNS/nKLvQqemd1K3+Nec6PwmjofHGP6dQmc+OMCooUz27i4dfe
	 lB2IIsawkCwBPqnyzMrSvf9kc01TWGZtRi/FPB2X2eJlGxwUOlFeX0Hh37uYUg6JH139c
	 lA8nXp2Q+cDP0k9wk+SjmC8H6uuUQquREbCHAVIULVinljy9a0l0y4TgUL+LsqrWuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Qx2J9QsfFAaC3JIKD4WJ9v5h6ZtW1hQTqtViw5csZdU=;
	b=A+dtTAg2fTBjXoXvmL823Uydas3MNZPGZcswg0hLiX1QxcowcAtZvrW1POLzv6dovCRV
	 ItySLkz+clL/q3OLln1DTb8gPSRTONp2nFsL+JKcbrmVaR/WAa1q+4q5JdaJaSqmMt9ip
	 ChCU8wwo5ZHABNzkiMIo254tFwfsysnl5ENHjXleFUU13fElSBLORyQ6M/Gws6FRxCwvB
	 si3ddTedusbFD8O+yX2YcUDJbvBgtCPQw1IywPiTtow2W9EtFznmVczNwiTV2mc37xDVH
	 Iy6EcMqphpi+LX2yi+65faedAtZCuc0uSa8yUFOGK5AEHTM5s+UgYD8D6e8PmVZB2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDFkSO89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AB1606A334;
	Mon, 14 Dec 2026 16:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BDFkSO89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62791F00936;
	Mon, 14 Dec 2026 16:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797267589;
	bh=Qx2J9QsfFAaC3JIKD4WJ9v5h6ZtW1hQTqtViw5csZdU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BDFkSO898eC3DSMRKSJyEpE5i7HQsB2uludeyo2ugeupJvuTr9jQn2OD8vMXZkV90
	 F+T8vTne5ri00Fu+ActuDkOWmLc7CgcjjdNOCR0C+v2xwhZutPiCDwibY0AWg77N8i
	 2dWntTY5O+Gtr+YROL8aSRRRjsUOifLacHb3UtdQ=
Date: Mon, 14 Dec 2026 17:48:44 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Crescent Hsieh <crescentcy.hsieh@moxa.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] serial: 8250: clear RX trigger callbacks when
 removing a port
Message-ID: <2026121429-regulator-greasily-be68@gregkh>
References: <20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com>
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
In-Reply-To: <20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com>

On Thu, Dec 10, 2026 at 01:54:39AM -0700, James Hilliard wrote:
> serial8250_unregister_port() removes the device supplied by a driver and
> normally re-registers the persistent slot as an unknown legacy port. The
> slot retains its RX trigger callbacks and sysfs attribute group, so the
> replacement rx_trig_bytes attribute can still call the removed driver's
> code. Reading or writing this attribute does not require opening the
> port. Unloading the driver therefore leaves sysfs able to call into freed
> module text.
> 
> Clear both callbacks after uart_remove_one_port() has drained the old
> sysfs users and before registering the fallback port. Its RX trigger
> attribute then uses the generic handlers, which reject a port without
> FIFO capabilities.
> 
> Also copy the callbacks unconditionally during registration. A replacement
> port without custom handlers must use the generic implementation instead
> of inheriting callbacks from the previous owner of the slot.

"Also" means you need to split this into multiple patches.

thanks,

greg k-h
