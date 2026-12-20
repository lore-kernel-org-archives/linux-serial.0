Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751406;
	b=c06Y6hDoZc1vIoa0xRZygYRKUVLimPv1VFYMTmGi9DTk6pKtMjsihmLhtU1ZnMQxmmBM
	 GgASaIDEfUdAKu6qM4OCwhzohypGjM23BpOI5FWIKjeOiRpDbLq8MgiYvj77ygVtg4yus
	 +rMY6UJiMc5hmnvKIPSegcjLc+njKS0Tb0xGb/ia5ll0PJUhPYyhBHcBJbI+JToMuMhml
	 fU+n7akRfpPcBI8rEeHVdBR5MWy+s5WVWd1R3KNODtCOWqFW8Qm0x7ApXR/w0fA+iNmcP
	 pgZx6X8LeBOurHzLYzoTnxy/IRiamy+7KT0pYNLr0dZ1O/tjaeaPbACRjk+JMHl+ZRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
	b=nv7ValdwcI/b5UFGUMvfe4d2fUr1tim4e5+QXjLTj+0L81EqE5+8nL71E/3vOC9kaUvT
	 KHX9CWP6c9twzsT/SgdzOFPWyymUmd2NOl6UCZ0oWk9VoO9mi/fthExAsJR+nHDDkFgJw
	 BASluWReGnYi0xdqp1S9/3Lu3b0h94DuR2tfmFtrc7rWk6zyBONcuwlcfcd4UqEa623hG
	 dED8hLeHcv2xdQAbph56jfo9Rat6DD/eA9+OQe9Rw6ulf3hvASNqtCA6/oFt9Yi1d8qsM
	 2SXrJHBBBYKEDbK4N+9z0+RkLJvQpS9rYWAvpZ0WdW3W+ScO7QUcDFjSMz6zhroKG0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fIxnKqO/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA1F606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA1F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIxnKqO/
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso7780047b3.1
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 23:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751405; cv=none;
        d=google.com; s=arc-20260327;
        b=s5vAY6t6ZHAYWlw6gTtp6DFmfojp8gV7r774F8DpHvyjJKwaBdPkBvR6cEtbxmVvU1
         KwnroyyAtRGCPxs0UWqfQzucSESeEExozB0iSWSYP6icLJry9ofgpN8fdslqKywDNTwG
         rJueM+gWgSH8TzCuIBOrIngQ86cRZj0dxavcIgJbeguxjSEJZZW5yg2DSDJJxO7QRfXy
         BPaYPlhWAsYRvhHIiiifhJbsPM9BZQ8pTEj0Xronkot1ejQRKnpHBlsPQdxgakWU1Nlx
         PGE32TmGMcDdo2MAkDw6K6C9400E8Qb0aaK371WGEfzbu01oJ5S9UtzOUSxbLyq6ad6b
         KFIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        fh=VC8Eglbo8Of5/ebKe+nGH74lRGt8sEmBVz64aPXrcPs=;
        b=Fri6brgxEe3/ljIGvmszjOyBNOtMlMYWfwXDErNowsf79EcSvSaoIJkcu8OC7pNmAF
         kLg3GNmvep7RnRIu9kgcA8cpuAam82bqipGfsxJdLhA/3ZldIWhwCXPohfFY8xpiNy14
         qe35/3ihmIwSjaMC5ISZVPSLLWAzr2ezxNUbkZkxQ9PVhJ+gokrDt9fNNtT8fImIcGKl
         ap6+xPfgGxYOY21V0blASwZZW+s7s8Gt75MaHIkneG9Ta0gVqAQEsTV2G1LVebJ7F/D/
         Mx5MltaNl64OuIcxUSTyNHtI/ajzJONm1/6ayZlGYSH3cmfhzO7Dq+P+gBy5RSixJ5MZ
         C8Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751405; x=1798356205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=fIxnKqO/TddLy2mFCpm8AFYoYN2k60o9u91O0+MMviRTNTEv7U/SrDA5P9kD6LZWex
         kcmtXWPgzIAn2wigg3h6AEjtcEvUh8j6vHNAg4WXgJ4+jSmW68cxiptCaO0GzixpQGmZ
         CJk+X+n2wa1/+tR2spuNgEinciaKoGBP1KTbc4NkcXPeS71VHD2NXXSZDRpEAe7wbDgA
         AadBJD66VnPe93uZauBwCosZARztAOg3p69x5N06F6TD+Ld/jfYPsejU7l6FGtR5i0hX
         +5tswlrJSlNCk5/t+M4SBkqTZjp5Z/n3uU0OSUohaxmgWbqkCqdUryKjJtlfcqc7bvoF
         EA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751405; x=1798356205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=eIHEqLpbt9kAqaHGTK3KcWJwxpUADImORjUBDgePD5mj5hF2kyFNTtLwcaJ7HhzZk+
         62phl9fY7+wbOymJR4gcj0gfGZ8HIzZMViuwQQbDxBQucLzuIVroVlVGL5u+58KOPJ9W
         3RZuuS3pQ+KSb5u2+Kqv5ZzDppkEkkemLQjO82jv5ZKGBp1vIoPnVzemaL8/J2+eLRW5
         vKHg+0CmokMnONZU/1olYAGkuAGUv/3ADFHMvT2XOnmZ/U8F2Qm1MAMJjJ2y9bX53cYZ
         qoU5EqOIlaXLfRXY7xki1tHlmNDQoqYHitRNefVS9JMEQor237qNGL+upMbLQIu4i0Gt
         FhOg==
X-Forwarded-Encrypted: i=1; AL+hErGa9kFYxZOrjTr0Tbdv3IgG9kuKhGPsrMeVnldLpMsoFP6NxtqTrTLfOHN9xLPyY67GFQdihP1C8Vk9eHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2O1aJq9fcAevYcY83tDxVM7qeGC5g8PBNwsqCSGuj78sTSFCb
	4jOU2hhFTasvOhPB2Ui4bv9W5q+cR9XgmQT9S3HxDjin8Q8Fotq0S5lu01bwsnQvFtu1bI6sBAA
	VL4tHjA/JEY551pnYtGiHKaXub8uvx5E=
X-Gm-Gg: AZFdTZebwQXE4nx6WOjMzLz6Rd8hRGNpqMMxHg4gvf2PoFmgm07F8JJOOUZB1IcKriE
	FGAyNaRh2tdWo/cmqhM0+1lieS4iK7QXzk46M1fZbrMrFuhTq7MdLFrtZsbHcBEucLS//cL8se3
	WxU8hkm9Zg8GdWpU536qJ+WeepGN5wBB2qWFPBYsEQAknFhFZBgkz53VEQeaSLC2b0xXkH/AdXQ
	UNLTB3uGetQ0YgmYr1LFIWdn96wq+oPqfN0gseL07ksbZ014Rc85bl+5mjxVZQhPNeXEISFxBfz
	Ql1XL4PWjOKp0+6ap6nsUf3OyeR29z+po41kPbrdBX5K/cnqzdxvOPW+7SEpUgMJC6L1v+jqeby
	R5J4tQ93a8Ehj9f4D4NPLQBv6eXCJQpZENbQ+Yn69cLqFtyVQ19gN16mi55s=
X-Received: by 2002:a05:690c:fcc:b0:8b1:f47:9c07 with SMTP id
 00721157ae682-8b8e3364c73mr13275877b3.25.1797751405294; Sat, 19 Dec 2026
 23:23:25 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218160328.3859305-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218160328.3859305-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:13 +0800
X-Gm-Features: Aa3M54prHYZhbgAlwsXjIsg9iVygIpQDOJ7wL7FRp_9sxg9dZFstg4mY-ygPee0
Message-ID: <CAAwbnpcwVvdAt5xfYPSN9ux9yYeqyz6sWJjaaTb_WmoPvd_S4Q@mail.gmail.com>
Subject: Re: [PATCH] tty: vcc: release machine description on allocation failure
To: davem@davemloft.net, gregkh@linuxfoundation.org, jirislaby@kernel.org
Cc: yiyang13@huawei.com, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:03=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> vcc_probe() holds a machine description reference while looking up the
> port's domain name. If kstrdup() fails, the error path unregisters the
> TTY but never releases that reference. As a result, the old machine
> description can remain allocated after an update.
>
> Release the reference before jumping to the cleanup path, as the other
> error paths after mdesc_grab() already do.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/tty/vcc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
> index 9adb533..49c03ae 100644
> --- a/drivers/tty/vcc.c
> +++ b/drivers/tty/vcc.c
> @@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const stru=
ct vio_device_id *id)
>         port->domain =3D kstrdup(domain, GFP_KERNEL);
>         if (!port->domain) {
>                 rv =3D -ENOMEM;
> +               mdesc_release(hp);
>                 goto unreg_tty;
>         }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
