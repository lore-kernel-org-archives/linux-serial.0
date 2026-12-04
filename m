Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378847;
	b=OSaBmk8T5TR4jmv+3tmSlSiq8RSKAyNBroMb0CYHUjsOW0Dp+DbJCx/KlBXjJnzRqgVB
	 NnDRlkxyzQt4LKaGc39ezuDWco4n4xzdDoIKdy8iq0vjqhZe+/amwjqJC4VIhWnpHAeQP
	 qoQGPN2fsIgu3uYYd1DiMLfFfwThzvnl8B/6seBQcG79VHLWegj13/GbcQ2L4ag3yFMlz
	 cNIOT8Xi/Jm6tmZveDFE9YAlx25q4GQgXDm+4iLC/gMM+MOm+xYWEzF++x/Yb39uvroQA
	 pqQeDxZHz8/f0Mtw/+memnUxeOAGsElS8A6q5FdVZWOqyrnZUVpUYWDEf+bMwwVlx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378847;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bImJ7B+cMozEb7Rygh2iADJmHHW452MeJmhA4Zzb9i0=;
	b=ykR41kBdF8aR7pGhIyrDnSW1M1Eol2bvCv2WxacKILOjhpkOEu4yddPZqrqw+WvNV2ui
	 1LhDz1OjWYFQNoxW9D2XickFH0zTM7awwVI1Xbyso1asm/Vpm5US9W/v5bKQqi/RPHb5g
	 t7TzLosPYwoDMuB3GJuZixs1EJSXUbd57x3KM8Mna4in5uvdnnnyxUBr9XvqzHYLgNAob
	 g0lYz8AgsjndzlJa/DKRxv16YY1gOvI8V6wBO0PyXyO5p1tiun1GcGYJ8pHHV1j1uGhSV
	 0C4d95I0yPV/i/la0JqQVXydOshfjpkXxMgCTTCrEMxiWX1Vo5EE6reBW42GzKc1h6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=razTakkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98082606A32C;
	Fri,  4 Dec 2026 10:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=razTakkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3BD31F00897;
	Fri,  4 Dec 2026 10:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796378847;
	bh=bImJ7B+cMozEb7Rygh2iADJmHHW452MeJmhA4Zzb9i0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=razTakkmenE3CF0WtT22ST+5N1F8lAhs9dBEpKwTj4oXYiwaR7bDeLwdSbtq1aHgT
	 E7x843fwEhsJBpq+puiVaUqXbJ7ykTQ7M4kTteyxk++d4TMzc2PA2oSsgvTE4zo0Gs
	 Ph3DwqgiIO7Rto0iA82TJ2DYctR93xAfsLwgFDSU=
Date: Fri, 4 Dec 2026 19:07:09 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>,
	Vinod Koul <vkoul@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Raul E Rangel <rrangel@chromium.org>, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
Message-ID: <2026120446-unmanaged-divinely-cd16@gregkh>
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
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
In-Reply-To: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>

<snip>

Wait, why are you sending multiple patches for 8250 that are NOT in a
series?  What order are you expecting me to apply these in?

Here's how they look in my mbox:

   1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
   6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release the transmit PM reference on shutdown
   8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calculate TX length before preparing DMA flow control
  10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account for partial receive DMA delivery to TTY
  12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check DMA channel configuration errors
  13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent DMA callbacks from restarting a closing port
  15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear RX trigger callbacks when removing a port
  18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: preserve BUSY-safe fractional divisor programming

What's the odds that's the correct order?  (hint, not likely....)

Please send these as patch series.  Think about the reciever of your
patches please.

greg k-h
