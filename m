Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526008;
	b=UhHz84oVoCWtnG4k5zxh1ElGFKnd4m8PgsnXwlodKOdYfncYyCS6mXfdQq0vTZfTyk/X
	 sE7oiMwXg71jGhL0bJd6WOCt43UgQ9iQHfgyapOw3vd9O0sDttfqtBbvKjI7fhQ87kku0
	 GOMBZm/7w88e3EQyM4VAP1ONl+u3AV0aGZ7atpjdVWbhqHk3sIYgxDEvxlxps0dJ91Tlp
	 wq4GWJ2zUv/XjMP21vVCX8TItoqCXGfb3jnIpdFeN1XK9dZQ54tLghTx2fRgS7/rIZH+m
	 bcN7t/t1MfUBReE7/YW8GJkdAR7yHxaY7c6otRHgmSm/toh24CXWtR+O2kVhnGOPtbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526008;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KXTj4kLQ/mBZ6LEt6EdLRT24fR4KrtALL6dKGftjTC8=;
	b=yTvPPTNxWkJkVrf89lOHh9dp8IW5NR+QyK1jJM9YalzKDjMDkmySOKJ+Ekuc1kCkD44r
	 Jz5CDyxqvjTE3+rMcmUP6Jz7QfzjEM1CfqCk7s3Fe2e0blw99RhIL+bUPmhjHGCeSF9TY
	 RutRkes1eMWbEe7Kxk6vI6IJwVV+IB0XuzQNvPMvpVaNG/0tb/oepj4m11DoxBSZnN6Br
	 gosl4KzdZ1IQhX5e3gNbIltg9YcEv4lQJ/VBIn5BXfzuPiHtDCBwv4fLP6d8QhH8kiRTE
	 J94WNRTnRtRwRaKvUYX3AGXSOKPGYhKbolTg2Y57HXiRAH69dvlVfHsW2LAkeW3Q4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZjkENKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6CC606A323;
	Thu, 17 Dec 2026 16:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZjkENKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205051F000D9;
	Thu, 17 Dec 2026 16:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797526007;
	bh=KXTj4kLQ/mBZ6LEt6EdLRT24fR4KrtALL6dKGftjTC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1ZjkENKBo6xOOVgTmXXLyTPIZH4yB7oThax13/vllQkS0sIKuvwOA6DZ1xmcRYfrG
	 73jsPUWWIMugpvzQeZiRN5QG9Lf0YkGEksQJBZ7LRfpEBmtOAJkbGOboLXjj6v2VYH
	 akFpir77BFQL9us6d2+HY2CVv3Geagj2DtTI0OX4=
Date: Thu, 17 Dec 2026 17:45:23 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: James Hilliard <james.hilliard1@gmail.com>,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH v14 00/13] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Message-ID: <2026121757-situated-deduct-5af9@gregkh>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
 <sashiko-outbox-272009@kernel.org>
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
In-Reply-To: <sashiko-outbox-272009@kernel.org>

On Wed, Dec 16, 2026 at 03:43:04AM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has reviewed this 13-patch series and found no issues.

Some applied, some did not, please rebase and resend, the remaining ones
and give me a hint as to what series goes in what order.

thanks,

greg k-h
