Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753600;
	b=qO2RySgEZv14zWqq5yRncZhiGZNhyyYpf4rPmqdMSLQZHlbMqC5FgsPpP7bbx7vgcWFq
	 otp3Br5ZaD6JEBr/tFdH7XW0o5PQAVXz3f56cdlF38uFDats1FZ2B1ir7ysUQ6pUWEgTH
	 96jl2oPQ1zdDfFHYVsRnfeS6riJ9jpLAhdtGPejx018CcjskGyd1OWgVJmKtPmklW/l9v
	 eLuyaVCtvQqMbNFdqI5kiDk1e9xSyFifaWG8aABf+6WepIeCyc5Qe6rOov+Q3whsW7vnl
	 O9MF2qyW54Ydq7AX9uxBWnVvvaik5HKm3pU9kgRG9DqAezf4D5bDpqLviq71AHMqJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
	b=qrHilkp3NT32JYLmhpd3YfKJhBaiIBW7f5qOv4j4LUsrT9+zY5thT9FiV9i9NDn09a8Q
	 hNZmYH4b4taE/gSFUcpJ1UivLQQbpQDcTMlJSC+sf/P2NUlyvQO4vT//nOa0bGVIV/qxu
	 UHxwlFii2UzqP0SWcTB4eWBN3GnV3qnP7bS29hifrjvfHPf/rsHgSAD/JKRdXw7RPvffO
	 e0N9MFfwR14NnWHkKXdX/0Y7+bYkHFaRs8LKg9iMFt3dpOoZzy3JH8NyotJhE3V+gXaGm
	 xbFbZBN9Vd+YDCioi6YiqtlwmEUVG5Q3IE8DgKCYc/Ohbo5d2/M6qCV3Zcjoj+9RtFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kqz5nbfF;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361FF606A31F
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 21:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kqz5nbfF
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso1391833eec.0
        for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 13:46:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753599; x=1799358399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
        b=Kqz5nbfFpWRyvDlKzcohe8S8/da3h92H8D2NOkgsAHB4GDGANGpAT2fsleKwtScf08
         xr9AmGoIlcGyAWQjV2EznlKLPr3T5GehEMyJ0urkuaxbR7X65YwZJ2jd/CM7HcNXCati
         RJii4cli0a97KBuPC7f+fwZ/cqEx5praLzwl9xm8LgmQRqspb0gQKtDjzGYsfsL0catB
         9jTGycm2H0TLcKRlyxcD0woBRquV8og2Lkz8lTwlxGz34rZ4Y9cCvxA6MuMJzxv8nOg4
         GxiGo8q+qhpJNzsIbH7HFKBH7f09eAVE1fdVIfp2Gt2PwEG/nCx0vZNoFkOMYBKnslFx
         sJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753599; x=1799358399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vv9gZFmKq0DH2wZXvexzS6j4QwnQK14gBvmrEZKwHfE=;
        b=H6nnEmYdPok2Ge18o1OcbjQm1EP4Cq8v1r/naQgnMkJ9SYwZ2qU9Oy2PTrN7cBCtMl
         t+cvWklUWOJ08tNKTPeaWVL9RfX/2aSSByM0cnFHrjf5nyl2jaBSjihiNRGWFlM6YqKB
         X3rJA/oXPx3zXbFB/geQMp+5QHlKUO9DfDhUWeRMYrrcEOjB6zyAdSDB72YgFPMyifif
         GU96+ifFPlhIn3hFwh/KjxNWQpM2bhnLq79xu5ylZVRwUtL9K2jDuzJX6qS9YwRiQq2Y
         oWWZ5+hdpFco9pn6UoVCYtljD8uxnsmPyFYbZmlDDrPs8TwPoUeCnVdNt8zbL37z1YIC
         /3Gg==
X-Forwarded-Encrypted: i=1; AL+hErEbcut8kxur9QCesJgWkCCks8yJ7TIzAT9F7ZdwyW1dlBwRfm5fvzmUGp14j+gtK26oV/GI7t+BrKbkXY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2plqP81ujsZFYyaNeTmTgfUjg9+ZUyJBzUeu/5Se3HeoyxU0I
	0I68Epenbggk/O+TzKrDbueUmGkEBTCaE8eR0IjVEkYJUnjlGbUSChMRRW4314qCEbs=
X-Gm-Gg: AZFdTZfOZn0bkgDo2ll5XXyjbb8xZs0CPlDhslLK63V/DwZUYwv53BvbBgR3Zrpt7SJ
	eqR2uKiRPHjhbtZE2Fk52LsUl42iWNgAvvhE/zJFVkXLs0/cZBmpNcMfMgGBhLbvPN+er2aR+XE
	R/egIjlvAg7GaNSuVBwvAqxCdubchggk+UZJWl5egg1pc9Mi+ejcI9o8PX5O3pZVt3S08myLJ+F
	+U4mcXsNxHMIoxhfK1ZO+CkXiM8rE6Zb862gf3c/TGUpkXQxlENYhXqsBRXQblUaC9/UxpZ0JzM
	AjcLTAYgDPCwtRGJrGOOunY/AhDkxMNb4S5n/yFSFcTfd05lVoJBKJzQ5sGzvg+crwLoYZgcwSm
	nWnT6AadeJLhuCyYbk96G5XHc9Q29GajpBt8p4fm1yRFeRtoW2iWivRc0206wZmRxKa9ywvg4Wr
	oNr3MfZjcd0TWUbrWepLK2Y3dlUMI8MbkogZNaPTJCGkDRP6ffkq5Qz5yLG5vhjcM+PmQM22bYS
	7I+ueIb1viwi9pHic//2XoDs4IhXJDzE0iBDfCYlm53H+k2lm1qfgXprb9uy294rc/dHhoU8fCS
	pvatmqc9p0ci8VP7jAR+lS2W0lb4j2vH+Cg=
X-Received: by 2002:a05:7300:8185:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38d472d5f61mr22929326eec.15.1798753599145;
        Thu, 31 Dec 2026 13:46:39 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm52769221eec.19.2026.12.31.13.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:46:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Date: Fri,  1 Jan 2027 05:46:32 +0800
Message-ID: <20261231214632.3341743-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202956.3226757-1-0xbeac@gmail.com>
References: <20261231202956.3226757-1-0xbeac@gmail.com>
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

Hi,

Please drop this patch. As pointed out in review, shutting down t2_timer
early and reordering timer_setup()/tx_work cleanup introduces locking
and UAF regressions and requires a broader rework.

Sorry for the noise.

Regards,
Yuansheng
