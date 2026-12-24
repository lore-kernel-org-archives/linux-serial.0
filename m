Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102264;
	b=ooHCt49oVlq8qRMKFvDd98ZzYLcFe8UaQ174RHsvj5XjGbQzQcMn1eB83Yjvvtn7EhOm
	 K0Ub57RxpkbWilltWng13o6EoZuuyZaZD4mYBZhoBFvhjTVK/b/TZKy7WfDtYmjMp2epj
	 MaXtD2KcQ3qMGyoLmHU3yHP4wy6vb72WEYjYoDo8cDJF1m7WIUN4OARcfHgLET9HGYBHm
	 DWDha4+Y064hVef++7HjnHFnFuwhA+Qbr+cssID3PGrJTxVsszbLmJlNQOgijI6oqjBFN
	 +CWiwbMzp6m9tNMFIVJyBYFQd0WM6t7A/2JCnD/Rf4h3hcXTr3Z5cIRIpuJnt7llcWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
	b=GZtJedzpSTL5uAYFDWHfUb+K+T3hbeQhrj7/83BQrqfd7v+5M3E6n7I8mI0+1Wrg/zWm
	 lKW9ODsxoQpd0YRL71Sb2nV36WN89D2aya26t5rAu7/0fgPKjiIJ9jX+M9iSdPcmldSiF
	 QAiUed2OaAs5c6FJ1EuDNHvk0adW/EfGEim8EB5Mg2Lvek1YjI6UzfkxNkz42gaxrt6pC
	 D4CcEIRj/nqCohpjhnJwD6Xj2n4DFGbHDBqB8e/VcQVNCaaRLcWfBXQtr7+WyWuGzDf3b
	 GQcLlpOIkFp58qR1kxM6iQc7eMGFHeENTZGURcPVGkXaiuUzouUAYoX8xvhvF4RfpSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F600606A31F
	for <linux-serial@vger.kernel.org>; Thu, 24 Dec 2026 08:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F600606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso434881fac.1
        for <linux-serial@vger.kernel.org>; Thu, 24 Dec 2026 00:51:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798102263; cv=none;
        d=google.com; s=arc-20260327;
        b=E8upzs4DMzi9yDWBR2gIkmO9yeeLArhuRDAZisMcThbV9Pr3psppeal/oyv5USUA6Q
         iBoecg34ZjY22k+bwI/N1IDmXCetzjabr3fUPTica3/JBbo/vRFAvwCh09QGED/YByR4
         Zt53kfhOzIrC8R/ZgGwSDVkmibOaptBXJDxYNxImu1pn5802nAMYJIMdVDDkOK6qtvmb
         f+HdlV0wCIQt/1cv0KhLtB5sKdmkqIPhlm0HDPMuvbv6cKUarVV51JqNTxVplAJRbhgq
         9m+pXQYwuPe3zcjzXiQ3Zhf1xpTCHhsfHLGeIxlskI4eUSne9KdqpNyjSXVP235yxb+U
         Si1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        fh=xDfIvNRww8uBGoVoIgF02XP/BZiijy5ofo+LoqdcyNI=;
        b=BboBXcihALAN8BQxopd5QQD1RwAEhkPf6VDw4XeD7wffPT1tuLIMUZDgWqjZbBrNRZ
         epVRgZNaQ01OBXNLopHPkpG94RoXDrjSAhM5RJRysweaKQUG8t2017hTXfghiIYYwZpz
         Kg17gcs+jgeOB5geUdGzjjz1U+Td6LakQ4ju4n7IGuszclh0U0YLR2r1VQOZNPhr7aB3
         B+seM/2GjnWzOqmOhhzsr3HQorP+25kvcBn95FHXY4VO9kf6Pl6LDKSYgCx4dKnTD74a
         MruF2KPfp5eILGsGFYllqnPzcTeZ4eWOWrDTITeyc7pG58uncJv3Ukm3DsEGIkzOAdby
         GubA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102263; x=1798707063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=R1e6T1CS4jce9Xs/gH2vq+rX3OIsEduUe8imrFE2uQloDAubUkxVvCJ7dWQ774hWlQ
         sdWs/s5keMjBScqjnRolbaPCcj+onCVZZaqnJTWpT4mir1SFZ+dZcTySNAeQnyAhabXf
         8IFwvpkU92Z/BmSPWMoJOf//7loE6Tr9JCi1extSpn6B7KMtAwfBPgq7iEwetxFcC7Ks
         Mida3/fcWo/54e4z0oaWpl+1OLdAG53NNMYcM1O7T7n6YU27RIj4waPegZ8dpzrcJ2nD
         YctTdJlgiiL9CcyLu/rxVP1dAzgBlfgQZcY7XTB2qh0grSOrMe1PurSQ8Fdujg5GRyta
         nJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102263; x=1798707063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=jh/8DWmITakEMe1XJ7HSTqlj2+gNq576DHPLcvhpuURwAn1EjIzDwmeLineza5a0iV
         ZGkiRMRlHW7G+cbhabglwI87rUMwy+t4iz+HEb96LvQT2itV6SVP4kHvSIA/aXz8vUBM
         vciEk/F1rLX02B5DMXQKbdMRrlCW5bZUvcBw1De6n+AxOmrbDHxPeWUgM2bjMmJsd96S
         5c+AcgcuO3X8t3dFA1pJNcgrL196nXZBxgJgDtrIFTXF0tAphj5U3DCOkLq5yn6SOkQc
         uN30VI66f6squ1X558Xqo8HMJaPOBKZQnZ6ExS661uIYPVWvwLVnXYFKdfXLGnGyPl5X
         LK1g==
X-Forwarded-Encrypted: i=1; AL+hErEiAMQzss+OCL5skNF+EOyl+5wMRaWVZVCpxYxW1Y7gi2NuuYlbfPYWxjnVrbOF7IDqCerevLGll8fd++o=@vger.kernel.org
X-Gm-Message-State: AB4q+uExWTocbYOn5y4p7i895y5cWa6cTZ748SlIuMLIBrxZmQElzNX1
	Lj8UNbaRk/pFBvwm/HEJQQ4fQUB/PdmNQVVnv4fxKUKHu/0MXKIztLRnYOrLiPduC7DQOL7aB6z
	f7f1hBIuKhhe7brBLcqLpp1HrnNmSl7g=
X-Gm-Gg: AZFdTZfgeDlEboySuJ+ei0toC9obzZ7oxQRKNAVMIXGHvCHOKxBYMlh1Th97RR+JY1b
	+fWq6MruzpkpEpe9FvvSfs+lpUtNU87CgHk29RCSrvyCRczbNr7TFobnyEqSzZdYiEW9ptkwxNK
	UVJXJxk9tms+OA/c1Q4lkV47a7Ei753QIp0FKo8uwXjvbpKK54y+mf9CK0varDYr973XbX+AWQ/
	WtMmKw+5364uWnI7UUTmuIW6n7B5orUVKF/eMpC3iTaTdd6y4LSUyK+1kAAwW47dLZah/1onjcT
	PCG7MqF9DJCUYAUgMYt9K7jmYmMX7WQXNaPwFdFRAi9PBzNyPt+zAMqjviIueO1JtIHj0/mSMOx
	V816QhJhS3oc6xV8q4n0wH4XRq7GEbWGHub5euhovUJeIP/V+qRiqJ9EB9UzhXqQmOmk296KxCn
	HVo8DkTYQ0MMw5/7urlHPHHQsxzxDvyRau/6PgPeE304GTNUffYrK2AjlNZ5D2uknBhlAIUCmfj
	PYY8GBYdX0UuufGpQz+IBYDYHwhouFdobgUZA==
X-Received: by 2002:a05:6808:5389:b0:4ce:a4fc:a848 with SMTP id
 5614622812f47-5899b58f129mr7140436b6e.6.1798102263131; Thu, 24 Dec 2026
 00:51:03 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218103344.46366-1-dennylin0707@gmail.com> <179759561187.979496.369644725618673963.b4-review@b4>
In-Reply-To: <179759561187.979496.369644725618673963.b4-review@b4>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 24 Dec 2026 00:50:52 -0800
X-Gm-Features: Aa3M54qLwJO_MfYUdU7WqMYBZnFXQcFJlayiQ5Ixotby3R4Vx2T_N5cmTUQiPt4
Message-ID: <CAGEkeHdi8U1Bz0t5+U1To677EK5vdg1WTOF=5M6T7KSgOUKK+w@mail.gmail.com>
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file owner
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Mikhalitsyn <alex@amutable.com>, Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	Amir Goldstein <amir73il@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-fsdevel@vger.kernel.org, 
	linux-serial@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 4:07 AM Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
> Should we have a selftest for it?

Yes. I'll send one as a separate patch.

> This has worked since F_SETOWN_EX was added, so failing now can break
> existing users, and the patch is marked for stable. Can we also accept
> thread id here and look up its thread group through f_owner_tgid(), the
> same as in F_SETOWN?

Yes, done in v3.

Thanks,
Hungyu
