Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594419;
	b=PgoCFeX3zvY45M44Xslr1+AImhedGdGYuLL6+kH2pRXI39f1mhtj9JOKKMtcn64hp0nw
	 Y+Ddrdezi4flPUZqiz+gMLYVrkGqXWQ/GD2DE3hSYmpi+OchgtqWlXneKomLEfQcVKD/F
	 LnfHxFt6+IcRXaV0OXusyxIzkeWBRenQ3OGVLc5RqA8HGp9wLOmbQDgFYeuo62V0+KEiJ
	 xnf5T6rzXT7wvcP6qjJSDwQWESWLHTYOREyK4evZFsV0YGfI7Mu30hT1BqL7phhpk7X8o
	 A+2hHMRttZDwPqgMq3DdnVB9UEX8wV/2jsYu/F9ac4w7oZjBy5skuOhPu4JThlAHSrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject;
	bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
	b=TqJRqEjjrSZXZT3nLHTNyRlIwKtuhZdJ4wBPV9xZBigbAICDTINsL1g00ZZHXufLHzBo
	 JciMZez6URXMihS44yqiqZ9lBIjoj0Tkx6OFgwibb61RrIAVS9Qmvkwx5UvYLmcuKrkm+
	 naAZ+f+eE+0MXG+81Rif0MiHsxBh6DAKXqh0OQjeXvy4fiOTBq2nIM5y3mgdMTvSjCn1T
	 ZI06PR8ioCkIT11EiqHy5s5MqO27vUChTqrPLc9FtK3LPo+MwXVKXzM6yodQzq2x6kFaS
	 bpC5uOoZ4tYVlfrU7jOtENIcdGL1oRiofoPKk1bAD634CEzXGZ8+i+0sKQg8sMhUEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=jUnzA2jI;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7902D606A31F
	for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 01:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7902D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=jUnzA2jI
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ada185210so759608eec.3
        for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 17:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798594418; x=1799199218; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
        b=jUnzA2jIN6wJeA1CFfirzLtAdO+DAlSmLFL+dTWp0pcpfewJxVdm4V70Ou7fTQ/YlF
         rHpXjDjQSIekX/v/ILHt6tO2i4KcDA6qjoElfm2Aui/o9V8jXYZzxMTrMNSodJeOrnQM
         YP4yoY+Ag5QDcxXgQcTyiRfVSB3mjf4VduLhEULJFtmUGmnKDDK0alV7uyDHTbqxiRah
         zl1lds3UxVy2VoG2FHSOLo7teWHRD6QxMP++XYoL/tUEROZ8k9ypsjriX939pooxDs29
         w8l21msgtO42zobu3hcDgB9yP/74HWcZW2Tslvqe5xWYvL2w0RvrfXlLhEuO9TiSDJ9J
         /Gng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798594418; x=1799199218;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EUw8JOBIDOsoMXNpEcsBXH4MECjCswN0xIMt4YWnDN0=;
        b=2v8sEwiyQTIyI/qONZo0rT0OvaFvazE6WY1ioTJref+EHaoxr2ICx7uE9jWL295/C/
         V4EbV75l1t3Cbo1/oIi70myBmDBvcUJT0/sQprK4Wudw86aIosjGeiP5Hj8MIId8TMpW
         Ordh1xcAzhde/tibxcbGp4+MUGD1CG2xM6WR1GVDhv1vBrqRGY8ARKDjyk7MuXkOIW3Z
         YU6iHDOWwoYK0u45GDyPLnhRRPs4pQKUkI3XLuxXYmVcKPPaZq8yclR7blh1f9nB/QqA
         mSzY1IOg+b25bOWSoQDiylvHxAK7BfSH7WimKteDD7DVA416iBjexYM5PrxkhFM+wqHi
         U7wA==
X-Forwarded-Encrypted: i=1; AL+hErEvQ5p0b2x2mRhJRbJhJN0MjnD+vOzVe0MAZldVUnn8K9y6vqubOXeY9Vm58za2iNXYqBHaK0vqt0GWzBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+W9f/OEhv5IsiKR/kUAWCxkW5z3oH6oBOpqTJi1ZyNpcphm7j
	HD4D7sHgq1CQb06UQv7tjigIYm8X8OsVITgOXO4OYsnYJ75jtYXVhB/Vs/4Xe2HrUsKbqYczux5
	D8eaJVJh2MhM=
X-Gm-Gg: AZFdTZd+mmVienFBgW/GISIvKsfMX1Oh/2hV/R/3yeL4SR5n5ejDTwj8wWdJlBzjlye
	CLpPnkSLVbAa6OPoNXs+frLmRYl/KbyLqbp949mCIOcvwgmknnytonDeAo18+xsec+1yIPWMCKq
	ytrhoZWXNOUIqaPoB3KJMJDycd/C9pRGIICREKV78IGDHWFRfy0tuWlRj1YoSQ5/kL77doYJgZW
	tX+9pYfdxsIZy3bF5Uxwky9bgkDLQHW4bqTURiGgWWWq3dtCwbCbGU1p82ct9sYPzXL63qjVcwN
	he7pSOIZQgF5gzYyKhJHrsJlcjDS9zCuMTZRnQK+tLurJvz5zmvA1j6CImTGZOSFs2LehfT+ozd
	+ttvAOyCxsR/EpnsNCfHQpupaCAXTWs99QyRYQ9RpmQ8tduzVyCAJatwnGDxz0B3kwdKHy6sUhB
	YDolfi9KKTR+MjImnFp+8Zh+RCMwHioIsKRSOVIzUaNo0P4+4sB2iy6Xa98a6aUmHNZ1fCKDYHy
	W9vmj2IHsrvifm8VA066Dd/WjqBY47hBoLqsd3JxNvk8ONBERM5s0xMO63EFRra1Z1Uueow37of
	y3tmanwHMvqCDd8D3dtzDbQ=
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr45057620eec.1.1798594418420;
        Tue, 29 Dec 2026 17:33:38 -0800 (PST)
Received: from 17-tty-xchar-tcoon.eml ([2607:fb91:4185:7cd1:bff7:70cf:507c:7bf6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm41831788eec.6.2026.12.29.17.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:33:38 -0800 (PST)
Message-ID: <6b345f72.0792333c.a44eb.b8f4@mx.google.com>
Date: Tue, 29 Dec 2026 17:33:38 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [BUG] tty: output can remain stopped after the final TCOON
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in TTY flow control. When TCOON is issued while
tty_send_xchar() is handling flow control on the same pty, the final TCOON
can succeed while output remains stopped.

tty_send_xchar(), used for TCIOFF on a pty (which has no
->send_xchar()), reads flow.stopped without holding flow.lock, and if
that read found flow.stopped set, calls start_tty() and then stop_tty().
The start_tty() is a no-op while TCOOFF is in effect. If a TCOON runs
after the read and before the final stop_tty(), it restarts output, but
tty_send_xchar() stops it again from the stale read, leaving
flow.tco_stopped clear, so later TCOONs have no effect.

Starting from TCOOFF (flow.stopped=1, flow.tco_stopped=1):

  T1: TCIOFF                       T2: TCOON
    |                                 |
    |-- tty_send_xchar()              |
    |   was_stopped = flow.stopped=1  |
    |   (unlocked read)               |
    |   start_tty(): no-op            |
    |                                 |
    |                                 |-- TCOON:
    |                                 |   flow.tco_stopped = 0
    |                                 |   flow.stopped = 0
    |                                 |
    |-- stop_tty()                    |
    |   flow.stopped = 1              |
    |   (stale was_stopped=1)         |

A final TCOON then does nothing, as flow.tco_stopped is clear.

We reproduced the issue on v7.4-rc4, v7.4-rc5 (fe6ff8d5d675), and v7.4
(87b69755cfd3) using x86_64 KVM guests. On v7.4, output stayed stopped in
344 of 20,000 trials. With the TCIOFF operation omitted, output resumed
in all 20,000 trials.

We found the following data race on v7.4:

[   16.257144][ T5052] BUG: KCSAN: data-race in __start_tty / tty_send_xchar
[   16.257154][ T5052] 
[   16.257157][ T5052] write to 0xffff88801bb76c68 of 1 bytes by task 5053 on cpu 0:
[   16.257162][ T5052]  __start_tty+0x64/0x170
[   16.257169][ T5052]  n_tty_ioctl_helper+0x119/0x370
[   16.257176][ T5052]  n_tty_ioctl+0x116/0x250
[   16.257182][ T5052]  tty_ioctl+0x827/0xb60
[   16.257189][ T5052]  __se_sys_ioctl+0xd8/0x150
[   16.257196][ T5052]  __x64_sys_ioctl+0x4d/0x70
[   16.257204][ T5052]  x64_sys_call+0x2472/0x2660
[   16.257210][ T5052]  do_syscall_64+0x171/0x590
[   16.257217][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.257223][ T5052] 
[   16.257225][ T5052] read (reordered) to 0xffff88801bb76c68 of 1 bytes by task 5052 on cpu 1:
[   16.257229][ T5052]  tty_send_xchar+0x51/0x2b0
[   16.257236][ T5052]  n_tty_ioctl_helper+0x2b8/0x370
[   16.257243][ T5052]  n_tty_ioctl+0x116/0x250
[   16.257249][ T5052]  tty_ioctl+0x827/0xb60
[   16.257256][ T5052]  __se_sys_ioctl+0xd8/0x150
[   16.257263][ T5052]  __x64_sys_ioctl+0x4d/0x70
[   16.257270][ T5052]  x64_sys_call+0x2472/0x2660
[   16.257277][ T5052]  do_syscall_64+0x171/0x590
[   16.257284][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   16.257289][ T5052]   |
[   16.257289][ T5052]   +-> reordered to: tty_send_xchar+0xdd/0x2b0
[   16.257296][ T5052] 
[   16.257298][ T5052] Reported by Kernel Concurrency Sanitizer on:
[   16.257302][ T5052] CPU: 1 UID: 0 PID: 5052 Comm: tty-xchar-tcoon Not tainted 7.4.0 #1 PREEMPT(full) 
[   16.257309][ T5052] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in TTY flow control?

Thank you,
Rahul Priolkar
