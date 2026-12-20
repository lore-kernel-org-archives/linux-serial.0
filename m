Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775620;
	b=3J7WgrvNUP52boAcTanogYWUIbhnfyaXUw+CNM/c3hNO2fDFNMHbcNXid6l1nDIr/9hv
	 TvKp98ahyKWbgPEytLcSOz8rvd0RswofYbI+EdMeMidUjGk1vfC7Qqz6JmjCgtZhfO0lx
	 PcLUGC1KZTHdq6zCpdosRaerGV47vVHtUI61qPjA3hBzRdjOHQq4nm8+W41Ks6CYIY2a9
	 D0Z9Fo/qlP9BTLExu6oW6mQ6A1bqO1bFBplb7MbTIHM0bT9lb44f0vYE+SXO3tw3La2+o
	 Z7C1s1NdbfZ9VCjv/UoZOpHui+bVk9X+7eir2PZMWeOhlMoltccDtR51S4ZPmu2qYAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
	b=RUIEbyWoWHCdfZHaYfr4P1bpN3qpBcqs0Og+52TcVp2OAF94wjrdlyP0/sGxa80pyAOV
	 gIwCK1jgMU4K6QZ0yTiHMMLxf5k1hzuClNCNAEaqKIe6W04zgxCG0pd9daq+0a/iGdOdD
	 BhBVVWWXoi/Glp4cjKTHLld6rIww6ZUUHHiZa5bH7L/HWpnTo0Kus3PXs7/EDWIy5ZeDi
	 M4voAOEpwrxH0UbqQkQf6lyJU2PHQb3bm89iOlgdYjUoXhtcauUd1VQ6RH7f1biewIwoK
	 BW1umB4Zf4x+y30iKozwNWjq1219TjdOG4b7w8HH3aGhm0KsplpCxBWWJjsz+hdZi8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ObShC/Zb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D09606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 14:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D09606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObShC/Zb
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eba406428so38222411cf.0
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 06:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775619; cv=none;
        d=google.com; s=arc-20260327;
        b=CpwbpU+qaay+YAT4WtpKWE85Y/RxAUGN9j0ZdJQf5nvT9PyTGM6Bpt+3m/aKWYTupP
         gA+OK+cEojYzXklPahgmXTEwST3hp3apJrDIRFCxlQntgov8KWjjs80hoxqLl3KOZmMD
         0lX7ZwmUT94LnirmI3IkECZ4cCFPu3CEyLlL2pi5fvhoVDV//nid2cTPzamIxLTjXFvc
         XZibUvrz+1gF1VcuMX+g1xFG4w4UdcJNKFvE6vkeEy7zMerbBFJWEEr6tT+iwrLVTVIg
         CE1GlSg++s9Dgng6szLhPAklJfVzqdfU3iLEyMc97Pf/ON2fKslOOxd0nsUW5JzOmKgJ
         BcDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        fh=sY7gCYaDzPlZJAWHIONmuSKSvl3wpZibSbS/XFqqZCY=;
        b=qPa6HezWE7VjfFNszX7NIXm00GV43/9i4B7SmjOH0Msm7J4CDG0UwKc/hrJaBMquTl
         e+nV5raM7/rsr7sUxK7wWS0frPQeOLJpaE2jP2XKb+xQ1/FeThPbJbgHg5uDLD/6/w1Q
         zEGQd7VulbRuRS7fPseHnf+4kSgXD1nyT/5yuNe+bJsI+lUK2+BHNPE6/2RIoNLVb8qz
         FEj/uRfjUZfE9Xxme36RXBXSpVj0kpkB6b4CKCHZHsPeK9NFBh5oFJbRp/EFdeySUx1W
         eiTCf76Us1z7ETqox7/XFzQeV8gXu7fIzCaazpWKizayq50s8PEV51ucvcvG4ItMXUWd
         YDmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775619; x=1798380419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=ObShC/ZbgbTokj8ApzMW9k0HW5w7xGTXji1PwPABs4+lCEpiMBl8zn98s2MftivxiM
         cR9pc+89Uz4KjziJVsu++3f6HFg2lLvr1yipc3u+Z/BeuUiC3jTBZWo8CMtwAwT5zCfE
         aCNocZVfxp7JlOCr2T5ZwneqAW0C7RRbPMo0b4SSGDaK2EAdDbEt847FwhoYD7L3wCzw
         2yV//5Wykg0jnV6duvt90YWRiRIkB1h7p6sQR8A083G/Y695bGIZg2i9d5JzO+f17XwH
         MzspBK82bqKnsss5pYAu8hjsLddPNuY1Tar/M9Se3KDRp5EPXRM+RZ5VYAVcc5WzuXv+
         /Qsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775619; x=1798380419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKeQZzrO/f1KWhcVaQXIsmNYyu99deVVVX9rk8m3DwY=;
        b=VTWdlZ0H989HWYOvh8XYxPZa3/1Xqq4E8qEQcEIOD/RMOV4rIpLxMeq5TeBV7G8Qzk
         NDVwldrEj/CA4SqpPMPk2Iyd+UxzvNFLpCJZJJIo7DXp14XZ+UBwvCHqWgeJFdy4ycWR
         9pFNJdKjmfZSliTPLfl9RqRPE77+rJop5SUgb+tmB4D36MyGBdV+4zqhpvSWB9mbva3p
         QAplf5rg7FFJS15Ptl9c5VFujEwUFu8GAiUpR6mEyLlflcK45h4hE5DEurARyVJckh+o
         kk/2hw8vGQ9Mh6e+OKV46kWMlVrftZctVxii+ey7fqz7aAtjTs/rKXMBtdLtCGrkY3gb
         4/Tw==
X-Forwarded-Encrypted: i=1; AL+hErG/SsD4mXvTgYXbbsPyeIZafXpk7vxxXpN50Eh+hT03BAUGsKdO4S0F/2suAQn++w/9ErylpFTH1fEW92E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvfW6buI/KIT4VPo94Cj9TCi/oWsifvQkBytRP8fIKZx54uQdM
	xm6+HkaRrkUEJJ7s3E1X/Y0OnRQLzzASd+39K9ZfGnD7Zax/MrWbANvV/uN6juUyKIRbe3y1MJ+
	64OVNS6+Gb88cY19fkRyoJIptgub91WQ=
X-Gm-Gg: AZFdTZeTeO2pg/S3mxQcGS8dQj/MgBfbIRlKeSzXhyqpto1MYNFDDaxPER3O/yFCReP
	ar/vHTUwkMpMes/Xe8tIxo7dHZAOrnwt0rbZlo0jA18CpKwr2rXfOme2wh/EJUBwCTUQ69AvqFy
	a2qIyddPREXKSpZ74pXrA5AiQejX2wu12ZgTiad/Na5bXXfQTSxhmKES8ddvLt8H9ZN5E+Rp7O/
	35hOHU8oknJbzARLGB7QKXgEqhn/CNA51u2mxDWvJ6WTfMbg8rECnKT9gi8y15B/SD7tdf87fwf
	I9i2GXj3322mx7/grBPHhB+mcc/92tS6+mx1wPG7eLbQfqlD42aJJkSjIwxTcYArf3cEy/MpjD6
	q3dRMj41lLJ1lWO4YzgG0bk7Z4QUEyOjysTQb297+zt0d3RdtQu8qIzLCvfaIs1AOx64bhT/ky0
	FLDY00xQbew1EJcQU=
X-Received: by 2002:a05:622a:34b:b0:560:74bc:e97b with SMTP id
 d75a77b69052e-560750aac3emr43156441cf.70.1797775619311; Sun, 20 Dec 2026
 06:06:59 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
 <20261218-t2n_bringup-v2-9-ffed55f99d27@bp.renesas.com> <sashiko-outbox-278632@kernel.org>
In-Reply-To: <sashiko-outbox-278632@kernel.org>
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 14:06:48 +0000
X-Gm-Features: Aa3M54oV95RqGAQ-45rpnKE7J8p6NRWXv1gOALH5fLfh-5TLyZGFqDPUVFrKrsw
Message-ID: <CADT+UeCjjk244aGHuE09VyQRoFgMDMB-vH22j43_bwEK3L4YqQ@mail.gmail.com>
Subject: Re: [PATCH v2 9/9] arm64: dts: renesas: Add initial support for the
 Renesas RZ/T2N eval board
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-serial@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] arm64: dts: renesas: undocumented RZ/T2N root compatibles in
>   renesas.yaml
> - [Low] arm64: dts: renesas: undocumented r9a07g076-rsci compatible on
>   sci1

These are documented. First one is queued for renesas-soc tree for 7.6

The later one send to serial subsystem and is under review.

Cheers,
Biju
