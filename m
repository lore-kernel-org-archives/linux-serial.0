Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849467;
	b=eHEzn00+B6zFltQ9+RSD+NnyDjc0boJLwa8pxK9pa+k3MvNZTWF5C7+fyP+fjNqSAbCo
	 7FbJJJb7bHJTB/UAnVESf2eqK8jgXmwnkovh2C6z3gEZgrgkS8fXqXQpiLPG6dQrbXsY5
	 DXOjy71UZ/4EG0c0AaIbmuDZPDKew/nkGRDoqxhl36SE41h2lIKXmC2iMK1Es1tIEljT1
	 jwneATDsfOIAyZeNytU6P89IG8hWN3sgnticEHDRr2malWd2i94qSu75a+LNP5kQg6KvP
	 hdCQiavUjsQMpDA367GCnbjGlKm4JxQUofKxeTgC17gwOu4s78C4dqEDCcGaggChApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S6Hb//otCO2e9ATIGOYAhkfrOG4CroH4xkTi0kYJ+wQ=;
	b=e+LUK7DRemVB719VmwVT3TaPWZ9lT2XqtqeWKDySe+dOP4kFLZbDoB4NfP85Z9PbXlIX
	 A42FmyzwkpFCRhdpSZmUWvAClC5iYy6g/IbpHuF1q+/miA0kXeJk9yKt1u30Oyk9V07eT
	 Hqqhsh6uaRUMOhyKOiAR3/iS8KynOaI1HEgQO3UuCf/jskcRdFRcbu+AHn2stB0aoa76W
	 jt7aXLj0x3unV7KQlxwde2C4pxKPagVaytV4op07QaUJGf1F7AHrpdOjXzSdr6d/p8ruF
	 9y40MNq5MnCzU3l4gg3wM7W1JuO996AUPV4puI0S9RUREV+bdvBxln0FWij+iBNiJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cya9AFcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA89606A31A;
	Mon, 21 Dec 2026 10:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cya9AFcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4F01F000D9;
	Mon, 21 Dec 2026 10:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797849467;
	bh=S6Hb//otCO2e9ATIGOYAhkfrOG4CroH4xkTi0kYJ+wQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cya9AFcWtjRucPtGKpUd0EPcOgQkSrFPumcJgA3/gS2FR7KJ1SL+CM55/WXm0uoEt
	 dZp1dMwH8o1qJyengV9SLv+emmu5vVbhaO4ZjczJx8kqCHRZ4vfHLmbjYTJvmYyHE9
	 1xSkKJPNWdvECgq1Xxf9QOUZ8/Y0zd8KQKQFEgIM=
Date: Mon, 21 Dec 2026 11:38:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: 2509741240@qq.com
Cc: jirislaby@kernel.org, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tty: pty: Handle flip buffer allocation failures
Message-ID: <2026122142-circulate-unviable-5aec@gregkh>
References: <20261221-ptyfix-v1-1-ee768ff319d1@qq.com>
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
In-Reply-To: <20261221-ptyfix-v1-1-ee768ff319d1@qq.com>

On Mon, Dec 21, 2026 at 04:45:50AM +0000, Zhuangzhuang Wang via B4 Relay wrote:
> From: Zhuangzhuang Wang <2509741240@qq.com>
> 
> pty_write() queues the data for the other side with
> tty_insert_flip_string_and_push_buffer() and returns the number of bytes
> that were queued.  When tty_buffer_alloc() fails, the data cannot be
> queued and 0 is returned, the same value as for a flip buffer that is
> full.  The callers cannot tell the two apart.

But that's something that can't really fail, AND as you are finding out,
a very difficult thing to handle properly.

Please work on things that can actually be triggered by a user, don't
worry about stuff that can not.

now dropped.

greg k-h
