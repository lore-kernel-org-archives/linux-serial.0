Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774683;
	b=etYXuHWq9OoBW8cWrjzqcoIb7D/MZrDSmInp3MBe+Xqyb3/A4jS72tbiMVx2wum7pnA1
	 McV9KErNhEIaU6yo88KuqU7otf86uNeG9bjUj9rkmH9+FAi7zhXnZ+TWsz1JNWGZ5QAPr
	 IzL75bLd3h4YWvPqFXTWk1Xm6x+CGWDKgHAVwJFLT5U03nLfpsMgM0t1BG8UcLzKjOaOo
	 WzZ+nGIzYD5OTdgnNf7WySXlKvap8wIbACr5qGG4hYQxVh5n0sJWZiKGqsWLXxJEMHdLZ
	 dFoSgQ+vztmlQAcwJYcFtRM7OCz5XFFrL3CDTdZGjbOveWgx0TYzlbATUOO8hI13ixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jeA2fzqcLzioEDLAGeE6RXqHS8JZar6zKsaMuow8fGY=;
	b=YPi9kEOsG95TrusZIcn0G9HcRwZ+q3kW+quzjcGK/DbHxRcTuFzxgy1UfrgY4o5wVnoo
	 9zuaGEdunvc7Wc4dEsAwGhDCbSsWCYhw17JAYiqL0ijSX38DsaMHpiGI3hIzAdeYHQtH0
	 J3sqq6Tg8rLUWmFJIVbQ9nAqiDqRK2qb1y8GMy7n8fw/6ragzDu7qhmeAP5OAK0Wspdac
	 zaw6BLsQpfaaDsu26apbrPii1HnUeJFPplMATpymUSoDgFEDAeE5Mixqw7ckAMheqQCBW
	 jzm7Kg8QiW0CfevJdAAHlryEYHJ/8Oi53/m1oPSrK2eiw3dy4/E900q14iFWa4iEb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPtqmTge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF87606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 00:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPtqmTge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B631F00936;
	Wed,  9 Dec 2026 00:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774682;
	bh=jeA2fzqcLzioEDLAGeE6RXqHS8JZar6zKsaMuow8fGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TPtqmTgefBBDuGLcnMwbJEZBRwP8uH6VG1xv5T9cGZ+Ey+GFyzB7N8COVvrE2kc2V
	 aldwnG9BOMVnBo9+J3/HG2mWW7SMLqA26iCTB3TGsWVVYDz2Vl6jKv5OQQhqzy+8UX
	 jREvpSGDPTdoWvKjH+zO0/FllAskzUxeOVdrkftb/E197K+Ke6Z9mimA/5gM4zHAzR
	 lEmiP6RvbeqoYZSGKrJBADCjA+6DsUpR26F3BV8DF3vHz/RGkJQ/7o3UdLPi2ZDBDo
	 mE3JDeuyw85Sd5FWS7PliKX0zuGgesit651Lu8+5oMTYYxbnbQdaX0reQyLp+JlK0C
	 dGkXcy9l8DdKQ==
Message-ID: <sashiko-outbox-257701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL
 hvc_task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208234731.1916602-1-elkin@google.com>
References: <20261208234731.1916602-1-elkin@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:04:42 +0000

> hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
> caller invokes hvc_init(), without serializing concurrent or subsequent
> callers. This exposes two crashes in hvc_kick():
>=20
> 1. hvc_init() assigns the return value of kthread_run() directly to the
>    global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
>    hvc_task on failure (or briefly publishing a task that is then
>    stopped if tty_register_driver() fails). A concurrent hvc_alloc()
>    (or a later caller after hvc_init() fails, or an interrupt calling
>    hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
>    hvc_task to wake_up_process().
> 2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
>    hvc_alloc() skips hvc_init(), registers its console, and can reach
>    hvc_kick() while hvc_task is still NULL.
>=20
> Create the kthread unstarted via kthread_create() into a local variable
> in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
> after tty_register_driver() succeeds, and then wake it with
> wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
> wakeup while hvc_task is still NULL (if tty_register_driver() fails,
> kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
> order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
> via smp_load_acquire() and checking for NULL so Store-Load reordering
> cannot stall a wakeup.
>=20
> Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
> Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hv=
c_console.c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208234731.1916=
602-1-elkin@google.com?part=3D1
