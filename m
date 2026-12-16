Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438201;
	b=Ldm4xEH+bImCLixYtsOn6g9KpTJm6rBv2bDOp2xXW93weiijTNkzrATXp86SffkwngKA
	 R/Dsn6pmLXuEroHeUUr/nHse/Fva8PDeR8piNJ9v16EVi7JUFHkoBBQedIupwI5Gdrc4w
	 nWIuSWXP+afr6mFj4hHMQHP5OKCiKCjuedD1xcsHL6a3hxvxAFJzgpZSg8b60CkZcgwUE
	 6c9O3TddtNB/2VZpwKdubvWNS8sZqJFaxp3u/odYmc/3d9yPJh2AgSmQ5Fzk7sfkhQElf
	 BdLQs4VUVO6Pio4gEle0QVBWQyNhHqgjOH6vRRfk3HfCUazNSq5CGFdpXGVRW5MtL7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
	b=MzDtmgS8CVqTmFFb4uDSvA0aRrq1jnGvBLdp9kO3hfYWBjRKmPWNRtF82pJa+DuZjLJ4
	 L0AHZ80ijXkeWd7Tit8YcY+MEDFunu6j+Qp7xf+O7TDKo1bOp7JSDGJJynS/fMZtmQe6H
	 AO/Epa2JaVBOIujK+55H7/kKuaG6F58Kdf6YuLmPARq0ckSRDYExrk1sGxgruGdiWo1Vj
	 g+qdhNAwILYIciVJ1Zpz4gWQjtlDpcQUqsb1IJ3WApPIlNjH+qR/R88aWIkTrekoBtRsv
	 /kktuFrSzJX0OMInj4IrA4ma95T/GHXAJwEN1Q618EhKmC0qf4ro70+NWwNmoianfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A27606A32D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so21751675e9.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438199; x=1798042999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=UUki6aOagmbXyO2vQoBAysPFs53zm3pHYRRnKL+Pcobrmrr2eM5du3jiEwEhdBmQjJ
         DR0gXdNhZAAb4JDSBY0Au2ZpbNl25kcetklydN03KPk+2NiRiNR2rcFoly7z3voTBCsZ
         61qEVYqW8xBeAAEudqFxepWAW8NWqit+ufnTDfCvatGVwKibZnhLG+7WEkmUM+fc1zi6
         rI6pt2gO0JAcsDQbfTx4etAZgxjgYQ7pnVqGeEgULJzHfGBH4WmKpjQafmTcjgAZhSwj
         EqL8wEL9lOvDyZAp9E/X/N7rYMn7e843J88Ql+mvdopYZVPzlwdr5eUJ6H0ZwAQbUJYx
         dPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438199; x=1798042999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=LGywMhCcor9WE42FPOuuuQahj2QCy+VVRecJPn7kDM0ecvxcfSgOluUEABOb2q7wf3
         ievaRy6IkoPvMepynNEF3J2FddPSnhwcaOyympqfq6OBPdo+zxN3Ziz81ThoUDlibcAd
         FblyoLDRp8Rotl/LOCO0nqluRpIVBz0GEAuL7IMre7YeDKTststoGIap7FlFwXhvao1Q
         PHPCPffhE19Jhaz9nR/pu3lbSpQ4+hLdZvZg9zVzcuCZwU3XhVaBdj7fjQd7q5XCq7Fo
         WTfW7ST430BZUEkWPXE97RT981wEG5yO/SSxvQ4w+uSA1XAmQU5oDIgfkKuujKjdG/Ex
         5OaQ==
X-Forwarded-Encrypted: i=1; AL+hErHsar0TbcAb7NPnPsSYlvgJwULA0VUpniXvQEgjPga469QAeGeXHETrMTCddFM/6SZ8XH2XfZM0M5I03C4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEidniQ16D/Wc5IG3DV+t6g+/CWUdZLFb4wjw6JcFQkxjrcOFW9
	+1I9UxYwvysQypvEQHgHSVhj9KswrsLMsRnmJrlsW2MRwJThBtSM3Gm9
X-Gm-Gg: AZFdTZerPxEWGR77W7SFeHuDml6nuNrQznGjpmEPGLc9rCk8RzNM+gfPdKEp8oAuRh8
	q6Fh2j801q35Q9aeKxrEOyjVvbfIP8DqtLHPvrwPly+vrMxKpOpxC+A/kvNAVhu7JCQOPg4lTsg
	pInS2RgoTPGwBWZ4xs8VTM01NK04g+zWJPHIQXEeKzwGlka6sHt4Eencj2K8lsVMwf9qwAlPqcx
	lDh6hgN/v8cLrqts8aMJdtwNWmGclsInO8JJT+891Jqbwc5PC72LGJCZopbTLN1/R7rnRHIAHQ2
	eGT4kKZZDPbEq2eazhBUcWs5UYwCrLhbffDoivnnhaxSTYBvK0P8NPZKtiG5V0SpRuW3IEFXojU
	Oi+Bs/WL6H+bnCnIo1rTclV8/IrK55GYDkFAwrgtVQm6kOGHk0WT5LKoBOHTkGuGoJn9zsjuR4Q
	WF+q51EBoHd/KtLAe28TZG/BCU0l+BUv4yvOwwMIXdWmHi0JojKxg2GAmFWaGsPnR2HI7Ihvn+e
	rv8D2UZr/zah9cGFNvk1wMJnuz2cyh5JG+T8AXuLQ5F/AQy3VJhwLQdbPxtHDplTz6ZAbJVx3cP
	X/7PRFIFAtDczw0130X6cXDRRThImId2Dcq3Rx8fbF3RBliZb2c6JUy7J082R61DtFxhZ8Ld
X-Received: by 2002:a05:600c:468f:b0:4bd:811d:5862 with SMTP id 5b1f17b1804b1-4bd936afabamr60150905e9.6.1797438199055;
        Wed, 16 Dec 2026 08:23:19 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm204730855e9.4.2026.12.16.08.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 17:23:16 +0100
Message-ID: <20261216162316.3209205-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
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

On Wed, Dec 16, 2026 at 06:15:54PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 04:35:55PM +0100, Angelo Compagnucci wrote:

...

> > +/* Set by the driver: autoconfig() keeps them */
> > +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> > +				 UART_CAP_MINI | UART_CAP_NOTEMT)
>
> Doesn't this meant those should be split from UART_CAP_* completely and be
> driver specific ones? In such a case we wouldn't need to mask/unmask/handle
> the mixture of the two.

Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
uart_8250_port, with their own prefix, that autoconfig() never touches?
Would that be the right approach?

One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
and autoconfig() can detect this type. Should NOTEMT stay in the table for
FSL64, with the em485 code testing both fields, or do you see a better
way for it?
