Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535913;
	b=e9b9kKcuG1/wPY6f2yHYjU8WebhjeKl8LDSH3tnndJ5BsYWSkT8OAf4wUGkewZ23uK/J
	 myXPzIEcJMqVXXrgIrv8YY6xZKPrFnHO4xPbgfw5c3xbu4IvQa0GTlXJK3abf+VAzkn6q
	 jaT00uBQuHNYUHuWVHJn86vUv4GXkNXfeUSDY26KqXwuofRByCxUZbBBRxnlSp+KinGAq
	 S4briG0qJk/IiwBRjwRXaB529gXMqpr+O6yApVZNWA5mZvhYspgLeNbhQ72gN+53DZ2U+
	 kibDagSGgD/Z7fktUaISac4VRAEuWZS+RiqJeGeec0y/r3hrwFmK6v5FkKF/4Keb9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
	b=2MZ/YbqwtAva3UZCDlj4WTN+Vr/j4GQiQJZfx8W7lmn2PpUwwPadSFPEE0Im2oP1XdxL
	 ZzrTRavRUtGhQIzh6clae1hmXto+vZ08xnzWjYLS7fJt2dYem45uZ6cjZ2dGDdLjdhx3a
	 4v+IbC3NqsyMRUhMeb9fRSd+9euHURgJL4+JUE865L1AuuY0j501r5kyViZSyhPR8ti3W
	 QcVWvG3wySFHs4oaYnv7bWNfZ8R2XENXWt1Few9DG/p8OhGLA2UJC/VhfcN1Z9nfC3RGg
	 lRdL/wVQiu0MOoL/dTBFZCU9PTevM4+dkpZpHjpERv2mHaCr3EOq7FW29t6Sg3thQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2KyFvW;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27957606A321
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27957606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hz2KyFvW
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b59dfe466bso3004533c88.1
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 21:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535912; x=1797140712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=hz2KyFvWPtvznS73v+M1tt5XW7Z8sG1AfLzAdLbGxjpz3c4G5abKLWBjbeIwlfXKX5
         7EXBEi2uGsRhw+weEMRSmr0W0zyPYzzgiiA411RTxR20uCSuIQX9BEPUdejVTO3N8GP9
         V4i7dTaAU6pTSSw2zjPimLQHsGM/V40lFollhgOJYlsjHdOMMKVOuE4qCCf7XgBeaZHr
         SYWByd0Obo31YoFMXW+LceFqSuNClQEMrSSfb82jsymGFKN/rfIgJEm0ucO8GeOl9GNR
         FEv2IG4X/vrZMPefdNIrRT58BQUNemO/8detmqghHbynvqggp7eBe20NoSvZiRFrR99f
         UA3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535912; x=1797140712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTobsMFQt9KxmOfK9IIh3kcDkLFzw/1z+gkLR6cSWl8=;
        b=HdgrDkZT7M52uKt2fbl4lLah14vFocIqqxm1q4e4qB75QO5CuCReT9PW0v/5cGXUuN
         G0DJmrwrfPhgw+YOUoeIvVoll0arlgCy7mVSrgL58A+LKgA1k8sf4szRWGBpGsHc/yub
         nOCx2o4MOQixVjTLSZm+s9/nxisze26u6qNuCIuVTq6jeFodSYc+5E0OlsC5hAKq8/N4
         C3kYtzTIRjtESYO/BAe0ghLUaPgr1wY8RFqJcvRuaBw+jwpLaBCYsdSXJ7d6GiXW9LsP
         YQOfFRNlYuOL73J8nWBDxOf4WoepMpxx2bFtK+NW2/UD6e1FNqoiOll3Bq9pxEmyhTG3
         3T1Q==
X-Forwarded-Encrypted: i=1; AL+hErHGPgsHuzsKE95TpczIK6Ez5uNWzO6Z+Ssj6keLe6QQOmBO90pni7EPtBdrV3W76qiNleLfmEzHuAOhbDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HBTJ0OeawKgLPk7v5z6fYulU6C7+PpB7yltnopMzrUlel0fDi
	b7BnHhyMOssxh4P/9dl2ypoIHxAiASfWBlYogi5INGbLuWYH2WitHbvy
X-Gm-Gg: AZFdTZfRI7nSljfo5M7PvTkatdzp2l+mOmTLFoWqu3eNnmLRMEVBQ9gZMCCSbn2NByU
	cAAovLxCGmsxdjz8PizbH+WTOP/77U6tdhfD0XwsaaV3FM0j8fp/ewE7kxrkxTLlN+yWhXiH6Aq
	W1UfpW0V5I7fARXMCecvjdUiqzJhGYVk4MAoU49Y6EBQByaflqhKzuvwx2PPnoyM+0j6alORKrM
	cRtgyZXtVmdSjaBma7JS8PKLNUV58tIHKluuJ8tJxuL4BuyvmMNCn7KJyB4ePlI/5oYG2R+MD6g
	JnijSNaUL2G4Zmn8NA7APhIgVnp/ra06/fELf0iWf25rNIZK1V5FkvdP0tdB40kRbhqFl/lL20Q
	m7/PzJikC2270Q4p2IPKtU8GhuneWDw5/tgwsFuWEjs30cp8yYQ6Nuv1jKoMabdFF9NoLfOW5rD
	BXApfwvNibGF/KkXcrKUZd6I9TeJ17fHex2A0MjxCEBNRaGbMJNEjF95kfcdnwuBSo8wIbw+f7u
	IL3ILfI8Qp+kB8WD27+8Pqw8jxEPHPI9qjG1sR2YuZCCQi6YdulHKw/C2zLJ6oigPddEBAobCeE
	Wm/DofwMVgnueqCAbaPhFXcv5TY87VKotdKTZS8ZUZco6vANaKty8gkWxdmJXMCBbY0=
X-Received: by 2002:a05:7022:e80d:b0:1b2:41af:c21c with SMTP id a92af1059eb24-1b5d711b4d7mr8911924c88.39.1796535912267;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:11 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Sat,  5 Dec 2026 21:44:53 -0800
Message-Id: <20261206054454.2995902-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120538-morbidly-rocket-6fc9@gregkh>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <2026120538-morbidly-rocket-6fc9@gregkh>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 09:21:55PM +0900, Greg Kroah-Hartman wrote:
> Your tool needs a lot of work, please be more careful.  I'm dropping all
> of these...

Understood. Please do not apply any patch of this series. The same goes
for "powerpc/pseries/hvconsole: Do not read past count in
hvc_put_chars()", which I sent today to replace patch 1.

I will be more careful, and start again with one patch that is tested
on real hardware.
