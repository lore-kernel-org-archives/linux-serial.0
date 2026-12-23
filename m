Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050165;
	b=q2JnOZp+PdSFUh6oc3x4l7a06ZKOu6jNUzuR/tofzHne89dN7llYxcG64EmAcQxSE2kI
	 juUMRbYsdJQ6vujNGONTW2BlXZtVh+qNA35zGKz9ZhJ9DlrNhdOoUvq3hfyMu5G4cldbi
	 xSqdM4jKQ67jmBBSMoAdrpvN/zEMw2ZWoGbL5FT9fZzpkDZfS3X6hn8BgkBVQReAvsUul
	 1BYFGVlRZ1RSavWfZ+WXk2Bdft9ICQKFYfu0NCAx2BDMQiEV4SfGeBTF0UnNkRnJmpPTp
	 cxYvthgLZ3dw0MBBIVfnCH6b8eycVA8zbrz8e+JjOCDgmb9wGPI7rMp9ya3bC13jQjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
	b=MO24SfZEz9sNSE3Q/6iDtpZSnXUSsOrOPdH5Kax+D7R0DL43LU4shjeMgqb/EdGMRBBd
	 2ycYfkHuaGbYpplhm2zT+7adanz778FBoVOOLzf7SJfJbsXtNkkzkUKHSKopbSrvwxeRg
	 TnOxhqyS2Xsekg5XWT+sJfiOP69ahLpra2l1+7H4az+fiAzSWPGEql9a0xyy38JflhV4h
	 9ICM+xpCGKtERT7bihodSAzcPni49vtCQgONFTKlcv+ZdRYWEJRkryDaWhssEOZtO02W9
	 JvO7P0Gtt0FZLTHeHRS6y/Es3G+DkdpvcWuCn+TBYgBntA0tqvGgZD3/E7XSa9d+uBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MSXQI46/";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7B8606A31A
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 18:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSXQI46/
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1354903f8f.3
        for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 10:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050164; x=1798654964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
        b=MSXQI46/gBsFJ+IVuzH/renIM8oFncR+9TTA+/IQOBRTLZtHvW9SwEMsMtrDV2jGbw
         7/1PjASmrcjD7HAaEmovij8tVWEitlphOyDu04wZIDNfHyumHEG9D50+um8pWZqFmJ3t
         jLoL4v9AEzWdN+JpO1iCzxn6G5dJTfQVvFvbrJk77BJ7eoZsLI9cifchgR32TZOIbhjd
         d4XaS9JosxBiq40FPZfWMiI1IwDw9lAKU92Ze/knrIp1NJDoG6TfEt5VbttyMoCRTtpb
         jVZMRAs72e6BUDbmjTNEUYNIsJka9GqK3RY/JsWIftu7e8oj85Py0rKEsOPr9Vvzqbr4
         +6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050164; x=1798654964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xgmjk/5ZlrlMqUnxGpfalfxDMGBTLy7GowP4sDLjR7w=;
        b=AEhIeZW87iPyc0gp2VOK33OhvH72YfBPxfp0OO7cEwmR+g+RKBU6VPJWx9/fSmQwKX
         9wlv2vXQjI9xE+Ido2zDYqPR4bnW3+4KOSA+B8aygusn7WAqoEmD6fl5ZbTlBffgvT61
         IVrtWRWFG0IoA5mMPwUwc06OUbPtjXSnlliY+6jieIhTWAnVhyzwKWLYRirlbZNPETSe
         JPlJARyBu/enQBdpjcWPaA91hEKnTLWkEyCZpJhScZLODW8uzKjFQn/HegPWhtDkgVwQ
         dBjB4Kvq1FAKXjKk4uu9ssujwTHu5r0hnhcO/8qIkwmXjtfR4kj/YJX7xPNWjRsL0Vpa
         ub6Q==
X-Forwarded-Encrypted: i=1; AL+hErER1Nx8dkxY9hCVMfS4sq4HwQFu+afMTxFHFmw6fCJUTVj0tolbZi5xOaIroYFnWbYMRknYisYB+dLTtI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJfBFKQoIbwt2/j7wEyvOjoUjmrwByZqT4GwisMYsuDuwccbik
	8MMZVmlxjcPkDzQTziGiCv++w9gx/vVDHPQ6FyW0tl8MCBWX1Wu1n71G
X-Gm-Gg: AZFdTZfiCcLC8ctCDgASp43d57mkG+b6D1gyz7FDnY91qV1WlGiRbvzZm5KbkVPvw0/
	tSSsGDh9f7GxDYNh1anNAldsNYldpzPiyizDWsvZTcKintN6sl7kr7iM8uGFLwR2u4z3jL1LhX7
	/ssdxFK1f18S0LszJTBImkFmJaeBS4y3+iDMeJTiKiuxWLFpmtYgxCBotVCROMeNTDGVlRsGrLs
	jl0GgSKu9TiOox5dGrVpiNZqYH4kin+Kr5v6AukHzk6gm4a5xiNg8hkiIEzb7PHOYOqLcFYnd4L
	7IPYx1Z23rmSRYad9SdiIfM7bsPfe32TcFVLy5ih2wQ349YEJOMBmmbFfHi9JuLlYR0xw3iqDva
	LRuLYcWUefo0ORjwIs4N0Wa7jqSNQYz7lO2klSKc2IeD91V7U7qpCT3Xh4/E9ffTuq7+PxXtzmu
	dFYGVd7/mwK076xU1j1FgNk53VmXmbvetYi9QxTWDKOh/UkXxd/XWVf5io6NRurqTTbPlCGLET2
	OLNi2+vvHBQ2vuBCfyMK0SbFxgb1ri8ugTgfa1nRDiuoySvbiIeJUt/f3YQKmBppCZ5m0wkGs9l
	ezsnSG9RZ151BPZ4GVzEXHjmKHiDlSc9BZ/KZj4Fi2K93ZZM9z1VyZKI6hdyMdR32k1xQWU=
X-Received: by 2002:a05:6000:2212:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4effe7bd457mr13280227f8f.44.1798050163534;
        Wed, 23 Dec 2026 10:22:43 -0800 (PST)
Received: from fedora ([102.210.29.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm27761168f8f.38.2026.12.23.10.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:22:43 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Bramuel Barack <bramwelbarack89@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] serial: touch watchdogs in nbcon write_atomic()
Date: Wed, 23 Dec 2026 21:22:23 +0300
Message-ID: <20261223182225.13668-1-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87zetyzmyx.fsf@jogness.linutronix.de>
References: <20261220182158.29193-1-bramwelbarack89@gmail.com> <87zetyzmyx.fsf@jogness.linutronix.de>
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

On Mon, Dec 21, 2026 at 06:12:41PM +0100, John Ogness wrote:
> If all write_atomic() implementations are going to include
> touch_nmi_watchdog() at the end, should we perhaps perform this in the
> generic nbcon code instead?

Yes, putting it once in generic nbcon code is much cleaner and covers
any future write_atomic() drivers too.

Should touch_nmi_watchdog() run only after checking !wctxt->outbuf (i.e.,
once we know the record was actually emitted)?

If you and Petr agree, I will send a v2 doing this in kernel/printk/nbcon.c
(and removing the now-redundant call from amba-pl011.c).

Thanks,
Bramuel
