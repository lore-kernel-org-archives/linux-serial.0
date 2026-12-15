Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340953;
	b=bddVUeRmBAUu0AWmJxdFEWLm6g2tsfxIkMFrwRpsptwCsiH3vgRxBwTqavoNwA2fy7ST
	 J8ZH/kD/1ryUZzXnYbj8zjwkCD9cC0+DFDdVpWqDKK12og0twMYbclQ+m/YuHAsiIzuVi
	 yoroUHqBO01VDyKTdIta3bn7Y/AuQxmbc981o7GjKl6wCQQs1OvKx5PQ7KuaFOUqbKFFY
	 aGXqNlplX1fQjg4ES241oKl5wXk33JWRbrwMQG+S6H+J+HngAZ4U9NVueckMswzRHcAxN
	 dY8LXxDiiRuTXWbt0l6KJKAWdt0uKHSi8Eu6GZwGcab52HzEwn/uD2LRmPfaYsG+mTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
	b=DJfyqctlI3XZgTx0kUyMwZRSt7ugSsCZZU97pHz3aFclIaLT7zlYZgVTTZQY1YavQDMn
	 mOQ63gKtRGsa6svHcvXX5gsSMphOD3CrskgtcivJicVSEdA3TJqiGJwv8XGNCoKoTQYZ7
	 FIKeSKmZ5wv29OSP9BVN5W+ujumNe+b6JoFks28Zv9wDYvzmXEUzWvVXJHf53LQ6V/moQ
	 +KG9uW/LbiHD6rFVcavybKlnI7MHS8FoRSijLvWudifz92jFLxdla2o65Z7WYdmTW1PSp
	 ZU/epw0SyZWgE6w/VXIWiFEkrnqn/ddjYZYNJIv2N3vzRb3Vdk07Oe27kVJTPvpgyGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA9ID73u;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EA6606A321
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 13:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62EA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gA9ID73u
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so147880eec.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 05:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797340952; x=1797945752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
        b=gA9ID73uP0Qgw9PLXsLNb8RHcBxmQfssFWU5c8Ftm8/QlAYAkP6SpTWD4U9yitJnOw
         53Ts0EwyY8ADakDYDCp0wx7jrWV2jIDQCUAEuap96uGPUiNAx0FHJ/Tv0HUEYKhMGgtp
         5r+9BJiZGpw/oL0QiaZZFdAhB/EujkBo00Efm6JsOKkHMY3xBnNrxaw7VCA1fhkmWr8M
         eheb1RjqoqMC7Nf3J6EBGXBvDhQ5vNpSiW41JIZYP6wAHZhCr0P08RkYuJVnjjkDEMd/
         2Ed+CEhrOC6nzdXJ0TKqK06wl8X1nWylzqbkBehJjdYr8lwvu6SQaNlBkHy3wU/e1Ac8
         gJLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340952; x=1797945752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QpD+WEKEXn4+CkMJw8IqFkkE4kVOpx7TytwCJU7L+0=;
        b=iOYP1xhXuuqAMadmm59KIUUnYaBYKB2/scjxiiHM8YWxxpzCuDSZFuMxn59p5CT5dC
         QKJjh4eC2VV8yI2RbE/vkgf7Nkvsa3MH1HoHGjNxLPmzvDmQEo/9YpzZVo3X7JKu13nZ
         2hnYY9V/NmdRQ0M8BJXsueYtYKwMs+q+i6cP2ekPcQlgH+sdThhmcv6siefY4bomEDEW
         5wsr3240reSsgg7V+7lFKVFAkTGsS5uEPeVu4ydf0RdaDYknbe/6Nw+GFGKULogTKY2b
         q9dIhne/PnviDtlsLGVdXiWOAR1kTWjskJ2gRTQGVj7Ci6QW9ks8lYmfjQEwm7UyKKHg
         jA2g==
X-Forwarded-Encrypted: i=1; AL+hErG/qvLddabfdRxDQRQDL9FILBgoDiqLCqz4yKe0KyQHcXoo94pdFDcUbUthuWOkWV9RDSJf0UMDdX+XsmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuEjW9LvHLreeA8j0rquax9f2z+k4pkpAZ8Ixl8cyGBKpqosxW
	3oGdrXhd7XvgS4WQ4Yn704COHKkCIKpaOywb1RM5sNHWHblkMlhyS0ac
X-Gm-Gg: AZFdTZcHL3k9cpiEIFDoPTeDVKWec0aaKY2FXKq2uqSMKJ8vo7TTK0K+WqNdizEGiIu
	Bf0lA6CZG0yUxCbSuwXiniUuZJmKL67qLZ0ILWHwPmwzexe4JpBCwzkD1JAYb/hhEQ8JvcjJ8cq
	+zNWlXCrGqTj1Z4TbWdTM6p2IrJ/qon2bat+prnk5/KuY+ksEI5oSPcz362hFeVDcwULQ0X9Dpw
	EVTbOx4In8zFpEFusBwLhW/fijiB/4LfDC3euDsXU8awDBhGohA2OYvEghFMcbHdYHk1D63L9EH
	CywNQP34uOASUyGmvvbf/bR9KlplwuIrQFX/q3PomWxI10RV9d2kfLDqLPLCMymKxyscxrvs5VR
	aJz+SsxhMKwP9KRiq9qLJom8Os2ckHxYpp10CjNS+/v9YnT+SEAquhlmT180EvxM4v+fH/KOkZW
	s3R6kDccx5cAbDiKZXkKoQc3MjovIuYPOA+qC+PVf0wBWjj5DgR8epSlQGueFxlY7dWaU7yeDU8
	hFonugo6o3o/Y3bJfAFwZkAY4Hx6qGr1AUDRQOB9xJXIVCm10ZZavHwbos+/0S+Ao2PY93Zf3gY
	50PN0j7xHQoQ9eYchNnStyia2oawOlwVpf0SngIix/zpJkAe5Z+voF8e5vVpDjExpvkQ/J5F0Bt
	8Sg==
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr12437213eec.5.1797340952229;
        Tue, 15 Dec 2026 05:22:32 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm5036485eec.27.2026.12.15.05.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:22:31 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Osama Abdelkader <osama.abdelkader@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0479f67e520e4910d370@syzkaller.appspotmail.com,
	syzbot+2430ce6b487fe0119d03@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] tty: n_tty: hold termios_rwsem in n_tty_lookahead_flow_ctrl()
Date: Tue, 15 Dec 2026 13:22:21 +0000
Message-ID: <20261215132221.3380181-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121421-replica-jailhouse-258e@gregkh>
References: <20261202180854.4154340-1-zhangjiayi1014@gmail.com> <2026121421-replica-jailhouse-258e@gregkh>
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

On Mon, Dec 14, 2026 at 05:54:38PM +0100, Greg Kroah-Hartman wrote:
> Please delete the changelog, as it is unreadable, and write it from
> scratch in your own words.

Sorry about that. As I said on Dec 5, this patch is textually the same as the
one Osama Abdelkader sent in February:

https://lore.kernel.org/all/20260211210838.45127-1-osama.abdelkader@gmail.com/

I only added testing, for the two syzbot reports in the Closes: tags.

1. The first report (the lookahead reads the termios while TCSETS
   changes it) has a reproducer:
   https://syzkaller.appspot.com/bug?extid=0479f67e520e4910d370
   Without the patch, the reproducer triggered the report in 5 of 5
   runs. With the patch, it did not trigger it in any of 5 runs.

2. The second report (the lookahead updates lookahead_count while a
   flush resets it) is the race Osama fixed:
   https://syzkaller.appspot.com/bug?extid=2430ce6b487fe0119d03
   It has no reproducer, so I wrote one: a small program that writes
   to a pty and flushes its input at the same time, with a test-only
   delay in the lookahead to make the race easier to hit. Without the
   patch, it triggered the same KCSAN report, and the flush's reset
   was lost 132 times in 10 minutes. With the patch, neither happened.

With lockdep on, the patched kernel also ran the syzbot reproducer on
5 test machines for 9 minutes each without any warning.

If you want this fix, you can take Osama's patch, or I can send a v2
with a new changelog that credits him.

thanks,
Jiayi
