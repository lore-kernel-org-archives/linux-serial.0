Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554082;
	b=dRmOGjGnAMbo6q4yiZi7yo9xzJox9U0iRLf0U+NG7f+H1vp7bBchYarPN+5eVQCyoAah
	 +GnFwr2vkrUFx2vCOXIN8WYQJJ6pRCytzjmTXCPi5vDXqYcGzam50T1TPhfugy4FAREKJ
	 PRx5gN1lFcrDRxs+KJV0Fv+SKxXGGE49qYQy6tWxi3Uvxqcvv7Ug9HiEqQeNk1z0gQU1s
	 9vtNWxWz1piXMi5dEYpGKEv2weGpDItxad49G4JueKs+D/F3Op6v+3GJad48wfR4MK+a8
	 XumV974nmgBFAMalfyr4pBDlZDHx4u/u2wPU2xVlrrPQ1QWi6PZAzeWd4ykx2Ay/P4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
	b=SxmeCj8qLGENg8NbJGy/ZrMa4a9M8C6n2SLrNoGY5PLMiba3MATRXBxXkVNSQia4W82Q
	 4YH3k6GGrKWklE3CqPY06C9KQAe9klWfa4cmpPnlEoPn8pVfHX0x9Yj7QjLRPKkP3Kz2e
	 VHGo1CIUoVVuIJJhASCuYpKwkkKTqFhlegyxbITnmJxLncz0An3j3veVHnW4/ZDQ21hkV
	 tN5gbQEx4ZR7ZWbWsBADmAxxyCaoqz2AfJrC4xIJ2P1jeoY2wBThxbKYeHfGisUyvh+AJ
	 fuE8II3/ZmUpvWxY+Ehjn9O6qjdj7/hc8eWFGGNRpVPn2bPgVDwqgGUPViFYgxqf38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IU8Tokxc;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED7F606A31D
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 00:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IU8Tokxc
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1499028a12.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 16:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797554080; x=1798158880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=IU8Tokxcp6Xw3vZ6ACTbZMGiOfyPhh7Q++xq9BqVoNDHaiFDHU8Ove355E+Mtzm+kG
         ysOIaDjT/uFErMdNx7XXhzgt3EM3qXgHKrWwQIQ8GLrMiHNDR5IwK2SduKojGtpuIjbi
         C7t/uTWAMeJsYPChYdxpCYOh3/56MI3H4DtFk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554080; x=1798158880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zS5teoL/4UF0BwMENi4cbXyxgP3kIVjW3cg9xrtD/gc=;
        b=JX0RRSyaEc2YkFg9w+ahheZOoP1OZ00/KFBKNfp6Pfsgd5PJ07JEunuaV8KwFZ2xuM
         FUH8D+2w1PSEslfG2/xTB7CpQj3S7kpvL6XHwQa8fFyj5PRtNy2mraq8bn/AXOS5U3c7
         PyOGfW7cgYZ4/qPM8XN1FRGQ0tUvSfZTIVBxQJ1B68U71afkM0jL+8LD869rxiXjAcXQ
         EUrNKH3Hyboh3B3kcu9EivHmjxCSdP2yJHmA8rH4RtGh/IwSuNu5n+ahLZov5wIIczQF
         21EnxCQ/+cIy/rRd+83Y9a0GIBMlEmnoajMedrMC/DLT2URBx4S6drUXWb7aqYStkk82
         BGQQ==
X-Forwarded-Encrypted: i=1; AL+hErH2XcCQT4GQOWYYpH/tx4aeIDcXXO645/5rXi82epXxv05X4CJGLWRIlkQD8nmv6Dkd5h0sMuGV6uz1l/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPyUrqzeSE0y0xrMmY8Pm4FSYA9ZlR8WwrMd/B0Qiqp9Ak2hbP
	rbtARRAgGX6rzPyiM0pQr/K3yS4ms3t6XMceD13iHdLXsueeiupigYQHATHqY8z2aTwmwgF6Erz
	syS12y2qa
X-Gm-Gg: AZFdTZcAxEqGrflXGtTaI2xlDCD7YQGK//CBB3Lbksw4k1qI2Z3F3rK+KLWhkYkwbtg
	RkS5aRm83wCXH8WtJl/7oOyHBjKY6MN+dKjQkG6gS4XMIBV6xmcHNP7Vlwy4Dfc6fzUfCcKj54l
	57qguQP4Epkssngg2CCetZRkb/qgzkCl9WUKBAI1ZEobJUtj5mDxTKNWjhkDdsPvuF+YBk8RdQL
	aUO4o1AwcM6DUec2xICNt2aAc+eqrLs0+S2Q/2DX+DHwLAs6DgD2A/WPqpoaYfyHyy3yMkC1zud
	sICpo2eDeSbEoe4bqCHDTSTDAkmLmDN1UE7ortBIsQCCKRQgj9pic9Kg039oVHHcPYcpFRmbtso
	hxIpPUvzTwasfAODPlT/U6Hocj3JSi7WeD063by3BqTdXCZs+MOX5zuEjQmmSkr03Mw+5vQ+cLb
	vcDvgZP2ubzRugmzFwu3byH1wqyrWRkSM85aS4U21LTaDLdmYoWMWUrh3DWI5uhYblePFCelYH9
	YxCZDR+AjLm+L85XlPAMtIA7EqWsy0LqVLhLOPqpXKLST39iNQcH4yM1dgo1lzYaS9rj5NIpdKF
	/+8KzslQvka7iGmNwDNk34R+9EAr7E7POsFdjZIQqXXPuXu5pPKSPylAfTtlQ9xjxVqZbSF5QNG
	dWtcZ7qdnWwndog==
X-Received: by 2002:a17:906:7305:b0:c3f:dce3:20c5 with SMTP id a640c23a62f3a-c56a37b9069mr244718466b.44.1797554079869;
        Thu, 17 Dec 2026 16:34:39 -0800 (PST)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com. [209.85.221.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm214912266b.82.2026.12.17.16.34.39
        for <linux-serial@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:34:39 -0800 (PST)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1099325f8f.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 16:34:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1d0hEA5Wed4wWRs2ZcxC0uJOi2E9OtVywbPsrZHm+l4X5B6nVLupFk6EozxzuaRoz/IXKQ/Eqyxth18Y=@vger.kernel.org
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bd9df4516emr55595565e9.2.1797553655959; Thu, 17 Dec 2026
 16:27:35 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217073956.16265-1-evers_chen@163.com>
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 16:27:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
X-Gm-Features: Aa3M54rJQI8KToNKS3zcWKKhdH8L--8s5BchnQWhSXlsDUxXKnGYkAzT5JL0sTQ
Message-ID: <CAD=FV=VYOd-ZGCP-soyqTACoBe3cSiaxK8LV3NF6UZdzbx-Z7g@mail.gmail.com>
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, corbet@lwn.net, 
	gregkh@linuxfoundation.org, jirislaby@kernel.org, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, kgdb-bugreport@lists.sourceforge.net, 
	linux-serial@vger.kernel.org, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:40=E2=80=AFPM Xionggui Chen <evers_chen@163.com>=
 wrote:
>
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>
> The kgdboc documentation describes how to share a serial port with
> the system console. With nokgdbroundup, other CPUs keep running and
> can service receive interrupts on that port while kgdboc polls it.
>
> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
> eight boots when the UART interrupt and KGDB ran on different CPUs
> with roundup disabled. All eight attempts with roundup enabled
> succeeded.
>
> Recommend a dedicated serial port next to the description of console
> sharing so users can take this into account when configuring kgdboc.
>
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>  Documentation/process/debugging/kgdb.rst | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/pro=
cess/debugging/kgdb.rst
> --- a/Documentation/process/debugging/kgdb.rst
> +++ b/Documentation/process/debugging/kgdb.rst
> @@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only m=
ake use of
>  ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
>  a built-in.
>
> +.. note::
> +
> +   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
> +   If you share the port with the system console, another CPU may
> +   handle receive interrupts and read characters intended for kgdboc.
> +   This can disrupt communication with GDB.

Hmmm. Documenting this here seems like it makes `nokgdbroundup` an
officially supported way to run kdb/kgdb. I'm not actually convinced
it is. In general, I wouldn't expect kdb/kgdb to work particularly
well in this mode. The debugger, for the most part, assumes that all
the CPUs are stopped. While things might sorta work OK if they're not,
I wouldn't rely on it and wouldn't suggest it to anyone.

Grepping for `nokgdbroundup` today shows zero hits in the
Documentation directory. The only hit is in code, which it looks
pretty clear that people shouldn't _really_ use this option unless
they're actively debugging roundup problems.

/*
 * If you are debugging a problem where roundup (the collection of
 * all other CPUs) is a problem [this should be extremely rare],
 * then use the nokgdbroundup option to avoid roundup. In that case
 * the other CPUs might interfere with your debugging context, so
 * use this with care:
 */

This makes it feel like this isn't truly a documented / expected way
to run kgdb, and thus it sorta feels like it doesn't belong in
Documentation? ...or it should be couched with a lot more warnings.

Maybe it would be better just to update the in-code comment warning
that if you use the option, you shouldn't use it together with a
console on the same serial port.

-Doug
