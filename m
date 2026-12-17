Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535597;
	b=xbUPIV1q9r/dmHM+vjf9cZRN5mmM7Sepp5c/8AwGiQGtW4GZOXfMYMM+f+7Tu83G24Bd
	 o/lZarbG4K7h5hL3bDF+cyFv/RSHayQqMFWckUWUs0ACd1rgTmCXzHE03aTWnoweAMI0D
	 zOj+mG1aQkl9jAKCZ6MFtSkRIXHYP7m/PcpmOlnq1tGRzsyPe5WAAbtmbwh6Q2CSCcXof
	 uU7JWrnsi9DH12BYLpmEucoha24OcWxb9H23+uUWAnKhvkbN7diTTacOi3hwjuQgg/+LG
	 IC6qkaIKBjON/yadXUOWaQMsWUz8pcqkdfd3vxjGZL95KRtD6US7IALDmRwA6B2ryTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535597;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AAQXoaeF9awY4ZUhj7HBnhc9ikwar+h0Iz9Thw7t1J8=;
	b=ZT2vdPFLQ7b3/6Zkgb4MlGS3+a/UOF17MqqOAJIssTmLhWdDkCS6Qj7Ihjr9moly033/
	 TwFAfLTfe7LsdUAdQVTVmWQtWX5yBpe9GjfBssEAQOyMSkSVeuvf/K48zkymkQZ/hTSHj
	 IH6ONpTxzsuJBD4wifijEc5dpUzeqwpZ4jbwtDIPLz3RnY6F1TiXEI+9Hsg0W8sPsDZQO
	 FIaxMfoOCJQIJNR5S34l7Z87XZj9/Ioq5ToBWl5kMO3+CetMokqIVaOzLU7GL8qOqMn/G
	 qt8TQ438eYmsOnOsvQNzkV8KXpgoY1/FDeVHx4WmlbjzO/dQfL0Jsi+ApQADXW7FvYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T1zJrt/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C62F606A685;
	Thu, 17 Dec 2026 19:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T1zJrt/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C651F000DD;
	Thu, 17 Dec 2026 19:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797535596;
	bh=AAQXoaeF9awY4ZUhj7HBnhc9ikwar+h0Iz9Thw7t1J8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T1zJrt/YXm+pYJ0wO9cXnNvWbezfq3u4pzNSWV5XjqU1ePYFJbqIHam087ebcgBFl
	 AH2E86/x5IcVDN1Y49eK9vNw/THelhqD5sgwfPCv53J1o6cJkcPVb9e1ExzfMleI5C
	 J8HGGbu1+o4tfpf5CtVXDCpaf8wGJtmiY8RaGuQg=
Date: Thu, 17 Dec 2026 20:21:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>, linux-serial@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250: Annotate hash_mutex helpers with
 __must_hold()
Message-ID: <2026121707-grimace-predefine-3e30@gregkh>
References: <20261217185111.3570567-1-lee@kernel.org>
 <20261217185111.3570567-3-lee@kernel.org>
 <sashiko-outbox-276013@kernel.org>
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
In-Reply-To: <sashiko-outbox-276013@kernel.org>

On Thu, Dec 17, 2026 at 07:12:04PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] serial: 8250: 8250_core.o not opted into static context analysis

That's funny, not an issue, I'll queue these up now, thanks.


greg k-h
