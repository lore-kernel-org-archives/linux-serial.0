Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714974;
	b=l9e9yBf/s31doB6ZDE2EyFqiytl5qrC4FGUX8Cer+81/91XltBUFVXcW/mwIHYF6Io4w
	 FgQQrDMaXs0lQoDeux8s7k6dQPOmgXIcvXlEoZH9EsnC9Nhi2YslClcvrNdNWiTTWynNa
	 /VCyRNbAVoCGeFBy/csa5h4njNuaT+5MKxiU/TRlunixVu9VHKmiCVVwHab8O3QbvKdsF
	 6TD/1LMgDi4fhy5whiZBQmi00CjwunqsrDpFL/w8wqnN/c/8y7I6CbKc1Ob2sbO9I6QQC
	 8VBY3iWBB5bKwEeI4Mjipin4EcQmjbGY/pDgJ7yH13Rut2V5aypqoh071PV+ditebTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
	b=2AVqjWDAsM30vdomJ+vFNHzIFZ9XAhgW01uQHxa2hF10KFgMfOjzFCDdV6F843y8aG5s
	 8UxniV0AfcBmcPAKLcWaoPWI7b/fw1UOZV+ysVV9dE3Qg+5IAimTTb9v2R1SJCLRI0cQr
	 8ea7zRlxyziQXt8yzsiA+i0xgNOL83MX2DX3BHF+GL7FpMCxtRUeJL5iq+pJzgeW6dZE8
	 mLEm8LDCq5CeD2Gh9/CVQmEimhuu1EF1937KisI2wWX3Tw7KO5CYo11yRwWo8sGTtI3Cn
	 0RawcHvMIk/P5ehde/xn/Ud6fHrHOHlYk6TgjFlQFqv23CdwovFf/rgk0nDkLgC4Pyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C02606A32D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 07:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0TI16i
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so468141285a.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 23:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714972; cv=none;
        d=google.com; s=arc-20260327;
        b=Ya5iVGvfBgjdb5rQhJt0FiUBjZA8oBm8DJs/R+wSK8mJuEPrUlxF4My0+67X01y5aU
         KZCxcLyaycvfyILMRjWPHQHwjffBXALQ4+zRWBnHNuDfOKAeVnC32AG4EjYD92ND05eZ
         QMSmsiO+Oy+EdG1CmQQNStn5jym3cOEaLd27AJ5K7/pEcOd7yLZv8cKgi3iIslCc7+oY
         91o/dyQBf056Ym/8Jf2BBoR9W5ObpxsEjKxk0mEC2rtfVqFDsIMGhfEPk9GiBciY5pgW
         0X6bLah9BA+IxpVgmztZKNiAl2LVqirCKVPyZGqy2J+8NrQM5Kp+zY6wUcvT+6g3CvOg
         FkJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        fh=SFIN00FYyVC3leVRukuuMqDY5usb79vsEOmmXTStmoc=;
        b=eAyMW1FvRh7L+7E0THmzpCnkYkUS5O3yMlIJNAp7bplJR0MNctNcrpBubGZF985+/V
         o2KXWPitquJGLe2MnHN+Z5Kz0Qkp+re8G+W6fReM2klikzsLTkSHq0SXOBTPcHlueR0N
         SU7paQcLGFR2kjJRBU/BQXCEBepMJJiR1tVzcyYtNbsFfD7LJFYtw6a47sBuBQRbasHb
         n6DEXYmVkOFCBDhu8yNVM04G8bOp0iNGevJqPL34iRbSDpdFIYNdXaxBRhwxk8vphZmM
         nHsSVoSxWLSxSw2zpMnwwFdnOvfNsbG+NU79abplK6mA360bP44vDinvtpP+PRUzo2XG
         Pvtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714972; x=1797319772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=vI0TI16iHi12Dw0cW8JJEAB1HtVEqVkmEEyCLrRyu9qQHwMDBeIsVfhN+SwxWYouLg
         jRGNi/ds5mWhYG/tv6g2GJhoRYwJsvKCTocX0uUTSaOcQLg/bNUtPycfuPaLxKBuh9AB
         rmQAYJy1WMojADueR3GPXlg745ej44C7KkiOYC5Ihbd3kFg2ePbFsSZKb9LK5S4UQR6W
         HqDn0MR1ALK/f91R8sBv4uVwtCvQBOgrGQUK9fWN6DYZfAPAVkz7ns7FJmoLELX4exE1
         FS8i7/JOvW4jTQnS6zxf6/fDrCKY6rmXu+2B4cHS5ZGEtqcj0jyMrMK1ZewSYakh3Lk/
         M3fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714972; x=1797319772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzkezUO84q0MFNHgpBCjHe/kTUxdD0cL2JJFU0vOS7M=;
        b=LDnbfyJw5wm6RpxLdXBgYOQ47kjisX2C+W7uASAR6I/H67qYUD1NXZf5N2XPPCvVEx
         FLs1lf383IeKB2PdpnxInux5VrwZvchsi32K4nMxSjFRSxbTd1sGg7uvyhztsZOlDYwb
         qEmFQJWJt1mCRpaFHwVVNDCvR3kgsxi6W/3J/nw5As41dugzHyPaTKsWKs5gsJnO8Riv
         XAvVe7iOBj645TSIM3AacpfssTfFKZigyM3z0ysaKp2Da2r6hc5x0eZ9Fihy1TG5TDWU
         lHxMOkIe32TSSPSlrgsktyapKknLZsFArFzWALeljHq2NNMgQmAe5H00l785WBEFg7qh
         HCbQ==
X-Forwarded-Encrypted: i=1; AL+hErEYtp7T+nrM6oZ0Sama1sm9kYhtplQtAYZQDfWA/ZFUGGS+brVYQFAzBezyQca+3+WgXA4KyaTTxqRNK98=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NDp88U2yUvLHBpz9N4ezn56q8pJcZ+Xk1Be24BxUSttQI5NtJ
	jHAVBdjuWgAcy+odeRmTXnUjppCR7ODK8f4kED/crmZb81hl2WraHB5aUJ2Go0UyXYtMSGEyEpW
	M8mw8MSt+eRONffY5bqk1g6jBxBgmFPo=
X-Gm-Gg: AZFdTZdz1wZdzISU8KYusAb/R8n+9lWWUxpIZYxcwVvaJ/S6cvKSkBL5sPS8iCWnLQO
	x4JVl2g5kv3v7LGXL+CGZ4WhEjVTpNM/ile3QNWqsgBGw2X4qh7MYTxrbqrpID35u1Nm6YYQNXL
	VoP95Ha7YKT7CYc493qBM9cbe9GeX1dmytpOO4yqLenLZjifvXw0c7NlfnOqar9BfNuEujxUU62
	24jWrVLyrIf8dXDQv/jED0aH4XNLxG/tNv+mAwN18Mo+kGULxifUwgh8T9wwdW9Bsg4YVre0+fJ
	kyYT5mpo0UFeeodCtOsP+wHF3aENpxg9GFYTblVKUc1Y9Cgf0XEswTE1+80AnZR/0l0khwKzzDx
	ZSeTAKbqDvMFTly+lZEwGTW2wDDUVe1ho76JkzvOpyczMYTwWgsoUd2RC3kn/UQhWzPSF8X4=
X-Received: by 2002:a05:622a:486:b0:55d:31e1:fe1c with SMTP id
 d75a77b69052e-55e38d7fc10mr188707531cf.63.1796714972540; Mon, 07 Dec 2026
 23:29:32 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-8-16d01baa330a@bp.renesas.com> <sashiko-outbox-255013@kernel.org>
In-Reply-To: <sashiko-outbox-255013@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 8 Dec 2026 07:29:21 +0000
X-Gm-Features: Aa3M54qJCB2Rjt_g-Wl9RjmgyH-nQHvZ2UudgkRAwD4MRStlj04ovPK4wtH72mY
Message-ID: <CADT+UeDSNM4mrfS0HcxGhXHsHz9jojhy1RPVJHVb=Ssn76Z9vg@mail.gmail.com>
Subject: Re: [PATCH 8/8] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:27=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] arm64: dts: renesas: enabled sci1 console has no binding or
>   driver match


see [1],  you already reviewed the patch.
[1] https://lore.kernel.org/all/CADT+UeCphkpndxSFsvLbOFxqJEfj5sK-u=3DttLaaM=
2+gPD2d-jw@mail.gmail.com/

Cheers,
Biju
