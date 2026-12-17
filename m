Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524416;
	b=RnGX3CdrN88O/7a7SZ4E2mJOskpml45MtZ8A3Z7yku8mmvHfKzmw21VHdijBswbLaDLY
	 omdGRW0/ZhxJLExCecgtehQ2ywhwDqn+pM8P33LjEyR+Dv2a0s1JHp3PoJU3n9mweZJOZ
	 9La+7PSx07CgbJ8MTl+9qZHPwbb3/7P+WGds4uyfDnxybk68rg84gatvzPHQLPCLRw3+Q
	 rIehdzV2bVe5/qWaIAasTVFy8STntuLkq7tcJsQbBjcwMl4zG92sb8xf9Qv3+fNGsVRnp
	 3EzAd3I062iHw1bgvvMKKQ4wp7XE83y9i1ikjZBmoVZu7FcLw9YnmVnvEBNjjjRwX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524416;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FdriS3L6MwzTMcHW/lXiSMnUbXjSpYtbY8Lfr5SWfv0=;
	b=eby44+qK1VwDTi+05V19fZhB8ALi9cWDl7sDwh4fAjefs3vF/hI7cS1ETGJwye27cT+m
	 wqRfoZO4Ior4XNSFujL/CGI7rDi7uW9cHC9QXGUqT5hj8exvUAHYD2/t5r/kIugnOy3Xp
	 +8ePSNKpGp9WCx8pWf1rgHYd3XQynUYrgRp8Phrrvrg1GASwTb+GCmqGR07kErn5Tjkxt
	 9efkqxFpuzF/+FMuJh/CdidhOnpoSQrYy9i1UvmvS6Ik8VPF6G4QxKD1QU8sAQdk9EuWZ
	 y5aMFCgmYH95z/nO5I9DgfyDpGrDCE3sTjoKgzsY0rsUFCaCIk5YhmiAWwEP9D6zBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIaqq4EE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11772606A323;
	Thu, 17 Dec 2026 16:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIaqq4EE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BBAA1F000DC;
	Thu, 17 Dec 2026 16:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797524415;
	bh=FdriS3L6MwzTMcHW/lXiSMnUbXjSpYtbY8Lfr5SWfv0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=qIaqq4EEbozHuHnQy5+/HyvJm5vGVq/ndXbpzV+4trB2ixB6PPM4+c8DggzwFMG81
	 gEH97cMQ/d1IJDte889+C5lNgLjhWVqKzI5i+GFHH+xe7PW95xpC7z4plV5bPlPKlY
	 ksmQyF0Cjq2xVil4Wg+/vUWlpJN8lZp9RuL8iIPQ=
Date: Thu, 17 Dec 2026 17:06:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: Tapio Reijonen <tapio.reijonen@vaisala.com>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH v4 0/5] serial: max310x: transmit path fixes
Message-ID: <2026121714-lunchroom-consent-3c4c@gregkh>
References: <20261217-max310x-tx-fixes-v4-0-5b2d46970586@vaisala.com>
 <sashiko-outbox-274938@kernel.org>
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
In-Reply-To: <sashiko-outbox-274938@kernel.org>

On Thu, Dec 17, 2026 at 09:53:37AM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 5-patch series:
> 
> - Patches 1, 2, and 4: no issues found.

These 3 now applied.
