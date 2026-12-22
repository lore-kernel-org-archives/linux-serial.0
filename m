Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902651;
	b=5HSIsGRAdkpDlUdpZwBh7WpO5UgbFwCU/jN1Oo1Dxh5nf+2lwpT8chAin6xZYwHy5aiy
	 mtG0JRlFHWegUpYvTcslNOx/3CEGEtJIAaMW/zwi4+Xqw2i/GIb5zxeKLIlJZxi4wYq09
	 zduH0p9onzRFTsFKqtuzD40MqpJxU+nAfApP4LKLvMPTEVyDgG1zx1bctIcRE7Bss/T3Y
	 TNPKU+NyihZPHs/YCLrGFzHR+ApXeSh9j/tHb90AChE2dEfXH+ic9cWB12ZeeYR9Y1VRK
	 TZYMN/rHRGgVuP3Ubv/+iY92NabOGfX5cavSIMgXLhwCwg7ZDiKEI0ymOCxGa7gfJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wsVRbN1Vn8j6To3dOD93I+Kkx8rT7bDiFugLVBudwSg=;
	b=ibmCVZAhOisMt1aIPjulWElJJemMn3+vzjGJ5xDYLEzqR4Kx+QNWUF2t9fvmUKb/PMDk
	 bkIpo3SQOYAdPVhd3mbVw0tK8/YWjKiP9xwWjBD98OOxhTXr1rqj/839VKrbIO4WkNPgU
	 qM/r/h+xORYY2Ln7k8CpW6McyUgXPX3I92vBvj9Bz+ctaAweSVToh8elpbTeRS7H6BRGa
	 2paOHeFA2aS743VhM+gFxUiichwWoyW9qADpbrWooYYCU/OU+FJ5rcGTvkNbYbvDWUUZs
	 nkMWEHb8Zq9qjbF1+AztY55cjYi1f1/nqJEZrSqHukHKjntmg1Xy17KOqs/Vdzh6RLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+DC11HC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48665606A31A
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 01:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+DC11HC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C941F000DA;
	Tue, 22 Dec 2026 01:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902650;
	bh=wsVRbN1Vn8j6To3dOD93I+Kkx8rT7bDiFugLVBudwSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+DC11HCCB0u3CKVyPCEgwxSWR8aH3YfIOemHmh9Gd0dOKH1XAib5fOQi7edibUVy
	 yTpPHeWoh3NMkjjfj9l8vEoN6KOYbsvnoumdSCmYQMryfThw0423ta7fO4KkEnEBds
	 nxzbPU0hQ+7x146acCEVsERBe084A5lURtZLcEvhYRszABMmEAAr3o3DHJ8Qcgk83O
	 uO1/tkHF1Q2nGQuzVe/Gzx31RTYOC6XvCqsq1/w5f6JxZO6VyNzBqm/Ccd7w2GHJdJ
	 3jPH4sXXcHTaa9rNOxaZNwUAB72iqekbdt/FUFdzYinKwYgb+1ijMzqwu35S27qVya
	 ThgsaxTN8qb0A==
Message-ID: <sashiko-outbox-283596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hvc/xen: End foreign access to the ring page on
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261222011206.1115572-2-oss.patchbox@gmail.com>
References: <20261222011206.1115572-2-oss.patchbox@gmail.com>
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
Date: Tue, 22 Dec 2026 01:24:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hvc/xen: xencons_resume() reuses info->intf after deferred
  grant end
--

commit b1e711e851205c7fcfb844503db9434e55a99f58
Author: Yuho Choi <oss.patchbox@gmail.com>

hvc/xen: End foreign access to the ring page on disconnect

This commit replaces gnttab_free_grant_references() with
gnttab_end_foreign_access() in xencons_disconnect_backend() so the ring
page grant reference is revoked on disconnect.

> diff --git a/drivers/tty/hvc/hvc_xen.c b/drivers/tty/hvc/hvc_xen.c
> index c407592442cd9..06494274a0831 100644
> --- a/drivers/tty/hvc/hvc_xen.c
> +++ b/drivers/tty/hvc/hvc_xen.c
> @@ -410,7 +410,7 @@ static void xencons_disconnect_backend(struct xencons=
_info *info)
>  		xenbus_free_evtchn(info->xbdev, info->evtchn);
>  	info->evtchn =3D 0;
>  	if (info->gntref > 0)
> -		gnttab_free_grant_references(info->gntref);
> +		gnttab_end_foreign_access(info->gntref, NULL);
>  	info->gntref =3D 0;
>  }

[Severity: Medium]
Can xencons_resume() reuse info->intf while the backend still has it
mapped?

When the remote domain still maps info->gntref,
gnttab_end_foreign_access() defers revocation and forbids immediately
reusing the page even when page is NULL.  xencons_resume() zeroes and
re-grants the same page right after disconnecting:

drivers/tty/hvc/hvc_xen.c:xencons_resume() {
    ...
	xencons_disconnect_backend(info);
	memset(info->intf, 0, XEN_PAGE_SIZE);
	return xencons_connect_backend(dev, info);
}

Because xencons_driver has no .suspend callback, a failed
dpm_suspend_end(PMSG_FREEZE) in do_suspend() runs
dpm_resume_end(PMSG_RESTORE) -> xenbus_dev_restore() -> xencons_resume()
without HYPERVISOR_suspend() resetting the grant table.

With the old mapping still active, the old backend can read and write
info->intf concurrently with the new session, causing ring corruption,
eavesdropping on console output, or injected input.

Allocating a fresh zeroed page for info->intf in xencons_resume() and
releasing the old page with free_page() (or only reusing info->intf when
gnttab_try_end_foreign_access() succeeds) would keep the old page isolated
until the backend unmaps it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222011206.1115=
572-2-oss.patchbox@gmail.com?part=3D1
