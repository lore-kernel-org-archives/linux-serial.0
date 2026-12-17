Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519986;
	b=Mo5GDwKmTztfDGmsF97kzAHDn3IEZTGbUkx4xpSWy3F+wUquaWwsoHjffjHsoUai2w18
	 tiPc17AbW8KbjwQ5032Gpz4uzsJqRyvYRgxGj/NdsXvIeziyme8B62hRXcaAheJpIhMwo
	 81WhhP4/mizRZhurEq9RI0Yn9qTdckWRZu9rJScKJ8JYGSEjJl7eq3FrljGvZc7bhD9bk
	 EplPcgp3DWji2s1vAvt6ZOQg2SJiQFb95W2Wn687Sq/ixg6fCD3SQIFCoG4YVNAf2qRz1
	 j6UXcHqwX4pfsMFJ8mlPpousb3IohUHlNlcdycAYFIlol+ODIgfiBJILCe1ai76nhZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519986;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y62824wx4UANnLgaNAyi1Aq4/3jURd9gXJiRyKcJxUI=;
	b=ctqphMtlbYkWhOmNFLfmcPQ6mQ3ByREgpJat4p+1G9IBLGzG95s2r45wuiQVlc1hm2rv
	 HqMYknurWJy4K0xpXriXxcDe5ljo0UCRN6VqxwnLNXvLHm5tHmZJwayxb7VCw/Q3j8Fsd
	 Mhp/B7zTrrigY538hbfz/+H3f64DrCqLHLF5hZLkhXlnlZcS3qaoA/Z4XHkPSHMshAlkX
	 H1hmdpLRMuSWoNmFeE8XmdcDThpMEgOGfAFys8vawDWa//lV4XpcNoSZioMYxPzVn9epM
	 hSEdVmNm0ja6Eq4qNzlljgX1O3wxU5QOAcLvNN6jSp5dJUEG7a842Dzk8Wdz4nHRMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=02BbSO9F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13347606A31D;
	Thu, 17 Dec 2026 15:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=02BbSO9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B7621F00936;
	Thu, 17 Dec 2026 15:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797519985;
	bh=Y62824wx4UANnLgaNAyi1Aq4/3jURd9gXJiRyKcJxUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=02BbSO9FWkhWqMJyQiKVIjkNQBPrEprUHeUtC0U940syrqhM8b/2vUGfjrAAsk2wm
	 +iigrq3+lx/so0e7ApqVjcSB4dmXU2TASt2KM/IGm7TNugysKar0fgO/831iG1fBVy
	 LKa1iNUWnu9XsmH7vmkOrvHIu62DhJP66rZYJe6E=
Date: Thu, 17 Dec 2026 15:46:10 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Johan Hovold <johan@kernel.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] tty: tty_port: release ldisc before shutting down
 port on close
Message-ID: <2026121754-outthink-oasis-5040@gregkh>
References: <20261214163841.2828495-1-johan@kernel.org>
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
In-Reply-To: <20261214163841.2828495-1-johan@kernel.org>

On Mon, Dec 14, 2026 at 05:38:39PM +0100, Johan Hovold wrote:
> This series addresses a long-standing known (sort of) issue with line
> disciplines calling back into a TTY driver after its ports have been
> shut down. This has been worked around in serial core by checking if the
> transmit buffer is still allocated, but every other TTY driver is still
> exposed to the race and people are now hitting this when fuzzing. [1]
> 
> Included is also a related fix for a similarly long-standing port count
> imbalance when hanging up a port that is used as a console which was
> flagged by an LLM.

I'm guessing you'll do a v2 to address the locking issues found?

thanks,

greg k-h
