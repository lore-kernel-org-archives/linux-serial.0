Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619048;
	b=JxIuek2tNB+xeb4zn3dHmTJvdfXvxfzmGtbG7Dk6+wMJKL1L/j69Ljo4+9LUqGgII87i
	 AkkdZvMhVUFMn4LdwwuxIZHowb/Y/tfHKvjpcSvMrgjtHoKwUgaIBbG7e0z6R3oLKIHM0
	 bfvb+2W/d0NiWVrW1z8qqWcdnXlyZh9I5/ABOe7UrfPMuP2qmJ0ficwuyXUBTJp7Rp3Eg
	 tcuhf3i97cVh5L++mMCaQL6Ah3QuPbzEcZoAKe3reWCMjNJNJ5Hnn6AMrYGfGPgkJ6qlB
	 VitJ6vEvzjHICT4YQ39CPOgeatQSkoKayP2IYKPR0+htCT2nKERDHDJ4+C5gb3wn0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619048;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=q+aTfM9UzN5JusK2nwBItPSdvRFsCC6e0SbTIM96ypg=;
	b=Pa77nlh9xdhnVRF1k1bNibvX/5HvRaDlaM4GUD/y6SXS0mwe+jCMjljz1AryQ/hk0ajQ
	 CAoJqIKSiKFVutCT2Sf4mbYWtrOiIuABqpkTc/6Oeas9hPIsxXz3BJvN775QjRO0690zz
	 NoQklecQHY8srIBB+g/TEyJPNrBM10OjP+hg+vJA5b51s8M5mqFb8ItPlwMrOvDjtDzrZ
	 cjiK0YXUQ7R8Gk/n/dH8UdPHpXOEf06xc1FqGu3v9VSn9InV1cKao8JjhDdHV8akdH3Hv
	 Tqn+eCDRpD78ehIHLZCEC9hjK7cRCPje6f5VxYVj2dpY/dZVwB2kwuNIXLimuUNAxSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsDTH9hR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084AD606A335;
	Wed, 30 Dec 2026 08:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsDTH9hR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135B71F000D9;
	Wed, 30 Dec 2026 08:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798619047;
	bh=q+aTfM9UzN5JusK2nwBItPSdvRFsCC6e0SbTIM96ypg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IsDTH9hRxP3RxTrVpAPgsKLP7vZpnaXqR+o17g5Odp2a3BAs7LJDDWG9JxzchNwe7
	 40nZFL+1nofMC9p9p2BYaRLuSlgbNELY2lhADZp5THpKmQOiF6CBidXDUvogvL8t4N
	 PzHFpyfFLEIkWRLhTE7Frcs/CFurZhZ8DeCYvqUc=
Date: Wed, 30 Dec 2026 09:24:40 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rahul Priolkar <rahul.priolkar@asu.edu>
Cc: Jiri Slaby <jirislaby@kernel.org>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [BUG] tty: output can remain stopped after the final TCOON
Message-ID: <2026123023-triangle-happiest-699f@gregkh>
References: <6b345f72.0792333c.a44eb.b8f4@mx.google.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b345f72.0792333c.a44eb.b8f4@mx.google.com>

On Tue, Dec 29, 2026 at 05:33:38PM -0800, Rahul Priolkar wrote:
> Hello,
> 
> We have identified a race in TTY flow control. When TCOON is issued while
> tty_send_xchar() is handling flow control on the same pty, the final TCOON
> can succeed while output remains stopped.
> 
> tty_send_xchar(), used for TCIOFF on a pty (which has no
> ->send_xchar()), reads flow.stopped without holding flow.lock, and if
> that read found flow.stopped set, calls start_tty() and then stop_tty().
> The start_tty() is a no-op while TCOOFF is in effect. If a TCOON runs
> after the read and before the final stop_tty(), it restarts output, but
> tty_send_xchar() stops it again from the stale read, leaving
> flow.tco_stopped clear, so later TCOONs have no effect.
> 
> Starting from TCOOFF (flow.stopped=1, flow.tco_stopped=1):
> 
>   T1: TCIOFF                       T2: TCOON
>     |                                 |
>     |-- tty_send_xchar()              |
>     |   was_stopped = flow.stopped=1  |
>     |   (unlocked read)               |
>     |   start_tty(): no-op            |
>     |                                 |
>     |                                 |-- TCOON:
>     |                                 |   flow.tco_stopped = 0
>     |                                 |   flow.stopped = 0
>     |                                 |
>     |-- stop_tty()                    |
>     |   flow.stopped = 1              |
>     |   (stale was_stopped=1)         |
> 
> A final TCOON then does nothing, as flow.tco_stopped is clear.
> 
> We reproduced the issue on v7.4-rc4, v7.4-rc5 (fe6ff8d5d675), and v7.4
> (87b69755cfd3) using x86_64 KVM guests. On v7.4, output stayed stopped in
> 344 of 20,000 trials. With the TCIOFF operation omitted, output resumed
> in all 20,000 trials.
> 
> We found the following data race on v7.4:
> 
> [   16.257144][ T5052] BUG: KCSAN: data-race in __start_tty / tty_send_xchar
> [   16.257154][ T5052] 
> [   16.257157][ T5052] write to 0xffff88801bb76c68 of 1 bytes by task 5053 on cpu 0:
> [   16.257162][ T5052]  __start_tty+0x64/0x170
> [   16.257169][ T5052]  n_tty_ioctl_helper+0x119/0x370
> [   16.257176][ T5052]  n_tty_ioctl+0x116/0x250
> [   16.257182][ T5052]  tty_ioctl+0x827/0xb60
> [   16.257189][ T5052]  __se_sys_ioctl+0xd8/0x150
> [   16.257196][ T5052]  __x64_sys_ioctl+0x4d/0x70
> [   16.257204][ T5052]  x64_sys_call+0x2472/0x2660
> [   16.257210][ T5052]  do_syscall_64+0x171/0x590
> [   16.257217][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> [   16.257223][ T5052] 
> [   16.257225][ T5052] read (reordered) to 0xffff88801bb76c68 of 1 bytes by task 5052 on cpu 1:
> [   16.257229][ T5052]  tty_send_xchar+0x51/0x2b0
> [   16.257236][ T5052]  n_tty_ioctl_helper+0x2b8/0x370
> [   16.257243][ T5052]  n_tty_ioctl+0x116/0x250
> [   16.257249][ T5052]  tty_ioctl+0x827/0xb60
> [   16.257256][ T5052]  __se_sys_ioctl+0xd8/0x150
> [   16.257263][ T5052]  __x64_sys_ioctl+0x4d/0x70
> [   16.257270][ T5052]  x64_sys_call+0x2472/0x2660
> [   16.257277][ T5052]  do_syscall_64+0x171/0x590
> [   16.257284][ T5052]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> [   16.257289][ T5052]   |
> [   16.257289][ T5052]   +-> reordered to: tty_send_xchar+0xdd/0x2b0
> [   16.257296][ T5052] 
> [   16.257298][ T5052] Reported by Kernel Concurrency Sanitizer on:
> [   16.257302][ T5052] CPU: 1 UID: 0 PID: 5052 Comm: tty-xchar-tcoon Not tainted 7.4.0 #1 PREEMPT(full) 
> [   16.257309][ T5052] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014
> 
> Could you please confirm this finding in TTY flow control?

Why not send a patch to confirm this on your side, as you have a
reproducer?
