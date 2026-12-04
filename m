Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364191;
	b=ZtyeiDgQAXWBKZ+MriT2674iPBc6JinKzWTGGu0vz+w/5uyre7oYJjdXRHnbJonqEihY
	 6FWft19U5Wtb7TzEl1SXd6/WRNQ3me5Vkjh0YFoqSniqGvypf3msOKOxpGn0MjPaAz4EX
	 U0d8ydQ0xrryroWPBeNbD0I7BoE05q5On1WbCvT+75HgIE4reOHNgI5XuFXVm5aoEXbKU
	 RaRJqJWUF2m90jqobJc3GF4jxbr39mPc8wQPwNmstDka3jfCnu+2F7vQnDNl2lDb6aIhZ
	 AqJRQUefizB/Z9OhzdCRr0D2p9zGT+qMAFlkAsUkDPR6b+VA6gdHHreIbwOSZtMmRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
	b=LVBF8SfxWf+SQm0gIMk9j2Hp98kJZr2q3De4rufcDLF4HdIzWupNZ0Oq6mHWeNa9OeC6
	 zRXYCPCgAql79q922LT6ESnBh65lRD22is6h3uNEedLCzaZrXRjKJCsYRJ7KIub/OhMmc
	 qYu/JnoAQDcxHWrQBFMljpEEbJrTXIdpoMbSCwmrJ1fclNAEO3iZlSx19VTfXeTxoHRqv
	 wRe3HMGAFctYRgpiYgJ5byjx08ztGgXIP0TxhPiiE12T9LI72sFhgS/sD23F7AfiJ1HQ4
	 XGYEEOes5F7h6G8XW7nMAtgq0o9IP+kCIaPQpka+pJs9mJdO5l4NSR2oHIg/+Sk0skg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNeEMX6g;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B145D606A339
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 06:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B145D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNeEMX6g
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so239352c88.0
        for <linux-serial@vger.kernel.org>; Thu, 03 Dec 2026 22:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364190; x=1796968990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
        b=rNeEMX6gJ0sAYiUYbVCNKXqXYbcDHnardWdTa5X/Sa6xwvJfinpwFU+5vRRBiPvVc3
         upqvE17h9T8T1WYuqeym6Bl4h+MjxYslf11or/zq+Ewn5grHpFpDJKX7eQLPXzKUyN2B
         CYVVkgM5byL6CqaXQWK/G7uO4iYVMu8kPLfIfiaY8x/68RunlSnRzGaOSyAB8xUQCC6z
         pm8pBaHtRvQL9c7pGDM4oz83ke+feR+tdrWFchHp3cjqsAt2h+Fe4cIIZe9KpbmQo0wP
         Q03QXNzd4X/mBcuPJ5WImfGPK1v1u57Ptl0zhSwvNXSyYuaOjIPTWTUgi3xaaYDje6Ha
         FDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364190; x=1796968990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oq6tHlO4bgcZ9yO+h+iQ37q3cn9sNwuml1wVw3SeF0U=;
        b=hWLO0aojJa9D8e6akPXlBa0X9YmbqCl0Bdrrvoxew3qi7sT+BXcZWGhbU0d4kqL3mN
         ezW1qPQuaR8+RFrcTH5sdc1pyJOHnwFwQGuk2q/HfKvvmD7qS/BieafzmOEE2dXS7SQx
         uNVnRfgkrItHPRTPEOyrfL8xnAU57suaWOC0T7/sCARXBxOjvErcYjZFtx7zHLQ1hNCP
         8U4z/0Cyx/hBKUz8vNjoqEC3fWDAjd2vyzLmdFgMWYTtdGQkZ98lAwEbt5/wE4HY8qq4
         eMlwXOJ27otP5ZyJMFLWxd20pGES/95iaSthqiGGVMrwLNn5KepoO86+h6S61K4CrKqp
         DzjQ==
X-Forwarded-Encrypted: i=1; AL+hErHHex+waQQwbiXvpZiTGn483DJecKrgazwiMTffoJdHoadmCMh2Edb065ZT2YtdNnkWFEP/jeA+d3FBbF4=@vger.kernel.org
X-Gm-Message-State: APuU4Z94/h9Z1dgYiH3Crsztm2XAy1IayjuSGwrpRnsnEPzE1xWsfdQX
	5XCDJo0hCnrzyc/hg90zVW391GWWcHZEhvhTxP5lY2b6PCn50RKzWdSVadPI3yQ7ZME=
X-Gm-Gg: AZFdTZewLp9xM663p6OpJhVNcOst82MXU+WVDTXFu+jhV7qf48hauXbfxLwfldxl3Nf
	ZNRNFIsrZjlHVTgsWS7t4sSq4kf2gFyCzm0XobwpLkzzPVGW68NG04edp5h+B0m85f4a8nHepN3
	zXyPk3DILU2jWfLSqH4mvOm/gw6wCU30RCedRdMwuFH58Y0L71YWf8Eqoch+Y5wTE/LkWIw5Cw8
	jM3hwycPGz/T5vYemD2kscTmHqJIsIO5v8LSQOG6HxXeVGxQQWTPXijtG168DyNDfRPCEKnlI/O
	IeelZtfdnFNacqOoKf4El+bXsyCHLJTd/yJiw86ZYzGZsufQCVQm9JWKRsPc0nneA6adV+3KNDF
	YF9L3ZOZFi4mL7svAuhYqBvawsTH9INW7FimTESGq6qqKRNSOlJ5PyZyJpfDLkejYFh7SWMgl1n
	TV4Imc7bueDHv0jzfVTq4MKohfFA0zKdlmvwpPDzR+l37oJG2b8Vh/gvAYBMGVJdIF0ECjYT/6B
	Xy8mHIFiQ3P69iGkmOxf5++G1+tMk2KtCtWnsVYjK4WWZgFPybr2ja8aJ+2QXG9WslzPGF/w/HL
	6F9gGX3vyiFmZwn0w2GOqDhjj2fxqKvsn83O/s4eZ5/6KrUrpA5NEDYG
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr1453148eec.13.1796364189584;
        Thu, 03 Dec 2026 22:03:09 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm3530760eec.17.2026.12.03.22.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:03:09 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	Zhan Jun <zhanjun@uniontech.com>,
	Joshua Rogers <linux@joshua.hu>,
	Wentao Guan <guanwentao@uniontech.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH 1/2] vt: keyboard: take a tty reference in fn_hold()
Date: Fri,  4 Dec 2026 06:02:58 +0000
Message-ID: <20261204060258.1916559-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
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

Hi Greg, Jiri,

After sending this series I found two earlier postings of the same
fix, for another syzbot report of the same bug:

Zhan Jun, 2026-06-02, where Jiri asked to use the tty_port_tty guard:
https://lore.kernel.org/all/5186FF3C10B2F8A0+20260602061539.1500845-1-zhangdandan@uniontech.com/

Haoli Zhang, v2 on 2026-11-19, which uses the guard in fn_hold():
https://lore.kernel.org/all/20261119024207.4075962-1-26031212468@stu.xidian.edu.cn/

Patch 2 here is identical to the vt.c change in both. Patch 1 uses
tty_port_tty_get() and tty_kref_put() in fn_hold(), which is what Jiri
asked to replace with the guard. I missed these when I checked for
existing fixes, sorry. Please drop this series in favour of Haoli's v2.

Wentao, thank you for the review.

Thanks,
Jiayi
