Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214208;
	b=s2tQqLm4pNdFSn8YpB9XXxxs6WeHcgnx+349n1EnoHazUw+/K3pICUYSf5DeIOYnr6wx
	 XaGnovyWiaBMVrsZPlgsyiDm1Rl4U8A1Gmhy0OQ6v3jW5QReLHKv/sLypnydPMqe4dksJ
	 RDY4JpN8RifKoMei3vq8+YM0q1RRRIqBYmYB6Z6AceN+TvpiYTMiwzao+NQ03dMGoJ3Ne
	 AhQee7DL3JXAokx/q73qwhWzjGuq6t79piiNMHBAvK+OKfaZYZ++yEl6Avf4uky8q8a0J
	 RbDAXTqqxD+396BE+sV1MohdOIiR25MWcAAaUct6fmF6Hwd0RshQeTkSfBymf61I7PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
	b=JDbgkwm7WN654cItIv/FYqGhwaTdxpPxm8Tbdb4A7gPxjXTD6DuMIBC/wXsCXjxFJV1C
	 Tw3L6K3Wn0ZH+OPp4RyFCZFskfE52B35Q8xtIuilnh60AUEyg+1QfCyEm+ji3fHPLJWJ0
	 ar37r7Jzhd+dY0UtCgp/JAVi7fA2FfxbhfNEj8Ddf2t1we0TmP7nvK1V0rr4v8n//MfE7
	 FhbHuFI8f645FKaNNsBEnP4rI+lnXwjCwg4LZoaOstA7QvgRJecWf1zd60yqnwsHgpvaD
	 dBc/zeTVvRv1ErrRZgLBHFpJKB47mVfsxbSJJ7pMxsiwTDrjL5vMAjElAUEo7rHh9MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF8E606A32C
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 02:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF8E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWzYRfl
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57e4bd7fb1eso919765b6e.0
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 18:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214206; x=1797819006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=SuWzYRflUWT6YORNp7qdRKiGNURj4DgbPktGwCQsAUvIcl5X4zMaCuP9gWDgNQsLaR
         0BwJ/JawEwNwH79vN2EcLLOz9E9aGJG4ZbbnMwVRPuqkX4fV4ZZaeKMjKJB4iyZkBTkn
         MaFdmgOfvuWBOVx0/lxTpEeyl0fTzY+g0g80gonenQ9JltQpCpwqnHgqRavdpDX2V33r
         Hhx8Tniq3c+7C2TsX0zX1ts7aEivr2/9npS0jxx/9gfQ7cSyNiWj7ylrpi/5wbAZL8UH
         MtJpvH5CFQDZz3H23L+G+lLTJh1Ug84AOiHNHxsKN6F/TeVrnoZWy0YxQVXq1EYYmhjh
         c8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214206; x=1797819006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=gsqqVJ52sgVfQRJyoj1unS+e8aALZ7XnHMeNFEvge8iNLYhi6D3PXvlBQYQ5cMqR5y
         PTgDBnL/o1XrxHwYW31Acbq6hm9Asf/oWkja+Wm8t7c4aTG8qX1V9FkID13wZVCDp7Uk
         4F2JJbVxFAVd797Gz5/fRmoeRo8Dyut9Mj26XHflaA6HrHPiOYCPydJCSpwTZbU4icMx
         wJsXKYAJnmAETkVYtWxCgG+r2h6KWuksk4QGErKwUeQoHpZe4ZLn168bdxCudQRgnC/R
         qpEgXiibOpEOLuN+ZTDVy+KqBJAR1IecljIJxIAJwTgnda/ELMBAwoBfdYwbm22h6+wx
         quAA==
X-Forwarded-Encrypted: i=1; AL+hErF3MRbJzYiJH9+/6T5TQtaQfbzV12oUY05tdgyqqdcyojBH4EX9ac1hBfEWLiylBOz6xWqNS2tw4rsjzBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rjw5OXI0oYKDVWjfEvsGbVie3FLhWCiHfYDXAkOutzS3xogz/
	Bl8bVwOeFAwrJ7K4s+CPbWTA0wUl+YXgqSeCXit0j0j+bH3pIFviWO6S
X-Gm-Gg: AZFdTZfdLAFd/sCEMETuFOHZ6JXTMiVBp//bu4L+YDidS/+j4aD2Ibqs3Ze5qS2XGeY
	uesY9/XFsei+aCLFA/99POwWOz0z2VyKbBHtJec4qZM2wLeki1+IyGWVT3PWrM0tDFm7QXLzym9
	ugwXufFsmQSeSH8Enect78uPbNBEoUdTyuru/7M2jQSboat0XU38386anzhipKsxRezd/u5+IrT
	hcWrfYNp25TVeChJ43TPbKa2l7rTchQgts4BZNtr/z1S8N1PxWSH+MJmYBycusEu1a+TnnbRWXH
	oCYmJjnqtd/zcIC6voQWrGVKdfYQoLp9z4ggRb2vORSgjq4fqTqVs6cO+ireolDfDjICVuANUI0
	fGinlrywPiUi4UqIy9o6pDK3U8H5fZTt+wUuC6TCrgwwhxXDDkEVIp7ixoYFCI6gXXk3/wSwTve
	anYnINLv5WTCTzu/qpVicU3L14FEDKoK+XLCi/ST5apvpZ05VoCaHthjkx2KXmykMVmG5u+a/S5
	YcY5LJGBFpDDpzuSrrJbdW0+0cITcCm3Y6lC5V9S765wZzE2fnaJ26zs1n9FhiAssJXQc90VcdC
	nubK5thbycKGVLIbuwwTFCpWDJd3nZQ3ntG0RSlRq7aRjj7UwvpVsFxm6lC/scKuXt9669Pw3vB
	OlcpbUYXQT+dUiyH/VFh1JyxoVywWSw==
X-Received: by 2002:a05:6808:1b2b:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57fedc7c8c7mr6556218b6e.45.1797214206649;
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4541245b6e.11.2026.12.13.18.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: gaohan@iscas.ac.cn
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Samuel Holland <samuel.holland@sifive.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Anup Patel <anup@brainfault.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Drew Fustini <fustini@kernel.org>,
	Icenowy Zheng <uwu@icenowy.me>,
	Inochi Amaoto <inochiama@gmail.com>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Yao Zi <me@ziyao.cc>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	linux-serial@vger.kernel.org,
	Han Gao <rabenda.cn@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Sun, 13 Dec 2026 21:10:02 -0500
Message-ID: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
      commit: 093fbea62bbc
[03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
      commit: b4cfbb827ad9

Best regards,
Jassi
