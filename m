Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211331;
	b=TyHL2qn3m3rqmSiNY6gdvYTv04wJ9yWT9weTwUJZjUH1hsCgqzNAlycTbQfhLKDgFLwq
	 bGZRhGLA9QerE9x+pm//RwOIt0N0q4svT72YYH6Ee75/46Kv9N1s7H7Tz9zOhhHXvyW7L
	 byStKmHA3/p2VEBxkAoSJ/1rhulAZNU/RXJ7Sq2dgQ8vjHBJquUMvHjNU6h/XnJ08BzqD
	 WX/hJuAjcr5ZMXmRDRKcxWJIhHqR4fJl8DGNqVIzERj9KFkHoCte1hVruzJ6e1Xy4Q6X4
	 dh8iEjbHA/GDqD62R/IGa+95OnZYp3zl8Oru2rPKmfN1AB7RLwKdEpU2UNrV87A3BdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
	b=ieWw3Uy0kDJwB3coM+Bya2qb0YOytTwm0oH+Ea+AXwNq6ErccFwbUjY0f04DCln1wRYX
	 qQjOsTwkax0WSou2rxm+H5WLxzYhXMZXCiaAAbgfMMasPKf25KwVtEV7KEJLo8a0cUFED
	 RVApY7o+jvdaEhdxeEOiO+RHjcMfvXWsigiYdiKvnPBI6IByL+345BFYsoDd/P3CDx4Wn
	 TGOUruFI0EcqqabGzI8BvLfH8C8K4FDhOCcE1E2Wkr0uSLqQVU/Nax2+YHU/29lJ08o/a
	 EOJxolIAqoZemScUEJrQNeLSwNK4p6dNQJSEywOx3czO/UvCJhGBYxOEOot+DesR8zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpXtcRDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E425606A327
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 01:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E425606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpXtcRDN
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3896798a12.2
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 17:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211330; cv=none;
        d=google.com; s=arc-20260327;
        b=FNYNNf7WeatnM79FEoRX9uzJoKVeWudPAt+cJJ1eTtMiATEwAlaUEAMHXj/lHLKwGS
         TyoM4ZIrLnASaeOyoq32qs/uC7kCZxo/mhiJDWHAZJOf0Cry/+1RmMEuSSw1UKMkVows
         yYEKLGj33aQMSt9Zi3U81tZPBsSJnX9ZoKMwrsuNa+OSGOvckhh/JTXQ+fIU5UGrpRYj
         wq6323fKp2cmA9m7US8qj4ouvBXxkm7mKVoHkyHwJoRlMieUNpL0wQBuouDK5IH0ciZW
         ZMl+ZBIx0BolFv2bZQN0xLlPKquXLLiiYvCeOhRtdYXzeWVT57pnKXGdxWOvyJQxMQo6
         z+/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        fh=TXi224zNgEGqRTUSi3/Q43/7R9t1YYXO2OQTYsWqX9c=;
        b=fRKhL2dkg8D1aQuHbE2gb8Dqx9A+I4D2kG098PGskY9A8UD6NfM7+ZliGwjTaclGxa
         OsKBEcjdVgr8gB68nygRG5qyq/Yfct4KyvTGtmpYf+r4RPQIF0/8IdBUuUUY9OVArVdN
         EJkYuNxrKf1HWc9d2ia9F7YsPDMxhO8ONlWYbnbSZQA++0DNAYiNJhgpGyHUDe6YlRdG
         EMtyXIZKu3bDfxEIhC1QIio+FtP/64Vk/AH5Sm46zzHGFyCHRILPotVxwjezM1+KOxwe
         QOTPRfY2Fpnts5bFRQGiZaqyVdTgCCDO6W67OMvBjOn5LMSsASE8wae0SmQRbxNHH70r
         CMjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211330; x=1797816130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=mpXtcRDNu5H9cwrbMiRksq6FNJG2rVRvF4MMVy5PfNgHIm60ybEh+3abQpjVjQOcWJ
         Bw6uLJkSAKbM7wgCsaACwtWCXQ6jd3z/j90vh6wv+QqyA6oVioBCLp7jw5FplzBXKfED
         vBetPXdoRKx5EOJFkM0ZkG9E90zbdlf95ZS5ebz/ondAwp9hRXSVahsnqkZpkZ6B+Hn5
         OwpouParqt8X+ksCubuemhxo3I9fSXRZiGK2u9icqvAqs6fWylH5CkC9hOjZTmdrkJvG
         nUpXEDMKHhTkUutO6TaCrH0/yNqawFGxchojpq8ooQ/1UkqEDWfM1MvTda3yHKx0153Y
         Ltfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211330; x=1797816130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdnWLka1MqKBWcs6LeMlXRcIMQ/M1Ks3ZO9UQ/5vJbc=;
        b=fMo+whw/DDcNkoK1AnUTZvRChncL3/m6F+UI5Jk+jeTIxbX3GNsrGrEa/R4IaL2amP
         xPMJHRxbxuL9gaJBPSLXiygiLr13KTGwVzDD6YLTzrp+FetdWLBu4rE9kbWJ86D2sIgK
         2VW1igfKsgVfq82bFypXEqAx8E6e/ExAKtv/PwSdEpT+6J5ACvH5lPJ7NpkT/Y+PRrA4
         1QBXPP7oN5DttGG2CRe3Q4LTJ6h/1MR6JK0ilVQbYuJhinV5tzt8IeNPKGEAmsiKCvfo
         g2PcX4BkyGhdBxtptxfT+1Sh6xB3zB2ityDL7d5qGcw48u5ur0mapnGbKyC7OW/ht59z
         cHwQ==
X-Forwarded-Encrypted: i=1; AL+hErE3MDITsM29bt2DoSla247Eaa7iJ1h/2xRJ86ZF2p2Uk0mRDwm+JmSLHN40mYg9JRi+qWuEbfpKkZ51CUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvzypN6geiFn/HN0VOdslLxt3AZQLqKSQuaUp5qfDSW85eZx3m
	GDKi7eYeLpfdEWiofFXyURiW81hW70Jh/kZ9OwnM31w1KiESh5Puw06yXDxvH9N7VqAVphiMf1m
	iLY+j9NtBZaCh6JPJf715kWWY+JajI9Q=
X-Gm-Gg: AZFdTZfv2AH6yW73OVakK9wZ48B0Man66iPh/Jr4wzRrg7Y7GpmsJeoA0PM/xPr3PjN
	iabFnkeHGkwhVsKlCjYqeZzf3jDu0Jog3frOWojvwhVdLwREfIWV2g1gyEUc2GpKLxSh+umHums
	ski6lTLZG3cXwE9TzoHhF1FhXzmW4oO7gM03Nqd9/iVreIiyyOB42PixzmGpv/oDL+xx8p2d4th
	zHx53IdtklGBVwVu3h8gPOYDVsZjcXitA5vNSO0nlWYmCYxg9qA3/Z/OQ4vCiWboD5vTBqQyHpJ
	kaJDGf5IYH2va0D7Bx3THTWFzlzXajgn2uSgDpCLI9Xy5ogweHLsG5IlU2trN0EmHf3UomjCP6S
	TFe8CbvVWeNeHxGIk+s4GVZr7AVvoKGggsjKrAA==
X-Received: by 2002:a05:6402:4504:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6c3c2827bd4mr2052208a12.3.1797211329840; Sun, 13 Dec 2026
 17:22:09 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795761142.git.zhoubinbin@loongson.cn>
In-Reply-To: <cover.1795761142.git.zhoubinbin@loongson.cn>
From: Binbin Zhou <zhoubb.aaron@gmail.com>
Date: Mon, 14 Dec 2026 09:21:57 +0800
X-Gm-Features: Aa3M54pgwVwho84nRQiy4hpWStmrcJx23y7j_9S1KiDAnQLs5Q-amumzeiFfHfQ
Message-ID: <CAMpQs4JSiRbe07KhUsstfCGUQKvAdjBxZTUt9zxuifPXzipH4w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] serial: 8250: Add Loongson-2K3000 UART support
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Huacai Chen <chenhuacai@loongson.cn>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Haowei Zheng <zhenghaowei@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>, 
	Xuerui Wang <kernel@xen0n.name>, loongarch@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all:

On Fri, Nov 27, 2026 at 2:54=E2=80=AFPM Binbin Zhou <zhoubinbin@loongson.cn=
> wrote:
>
> Hi all:
>
> This series add UART support for Loongson-2K3000.
>
> Thanks.
> Binbin
>
> =3D=3D=3D=3D=3D=3D=3D=3D
> V2:
> - Add Reviewed-by tag;
> - Remove the original patch for the Loongson-2K0300 UART;
> - Add ls2k3000-uart to the existing enum instead of adding a separate
>   two-item block.

Gentle ping.
Any comments about this patchset ?
>
> Link to V1:
> https://lore.kernel.org/all/cover.1793776192.git.zhoubinbin@loongson.cn/
>
> Binbin Zhou (2):
>   dt-bindings: serial: 8250: Document Loongson-2K3000 UART compatible
>   serial: 8250_loongson: Add Loongson-2K3000 UART support
>
>  Documentation/devicetree/bindings/serial/8250.yaml | 1 +
>  drivers/tty/serial/8250/8250_loongson.c            | 7 +++++++
>  2 files changed, 8 insertions(+)
>
>
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.52.0
>

--=20
Thanks.
Binbin
