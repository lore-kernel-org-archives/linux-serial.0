Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774332;
	b=jPYC0iEGlM3Tzvydmm+q3KoFrWX8aZ8OkrqCBu67H6MzEmphej7UUZGsv+Mm/hWLj9Sw
	 DenmkWgHVnJSfCdnzYD23K4wVY8dChv8vGSIkEHSj6V6NPuHkIalR2DRqCMXHzBPTSuwJ
	 +huMo89uWXMv/Xu7CgerGksU1eWrYciYYwpatGS4x2LRW24xyDCnzD1pjOt7mi21zUQUY
	 h1tw1YxULrR9t4FdFG2QnX27+xlqsfp/c0mhXe99ccg78PQZ/6B3/qNOqFFkQUvlN59A7
	 U49g6y5rsLM1OFJel2/t8vEtfChXfBy+5xuCCmSZGkPzkbTmrfU/dkatuHCv5eZRB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
	b=s0sz0IRhK05z+PinW1jvMdL3MzT9AXyINF+m3I7nbQgnaMwWjplvMoo34uFWh5kjkGhg
	 4rYr9NfiwZpMezXLvs3MrhIrL+bBZ2QwnfJTios1mCUa8rh70vZeqAZqz+WTDw5w9hiFC
	 O/wqit9Li1ANRjeryWfFrPB8z8g/Rt1Efk5g9RdnFP1OCaFOmscw/63go+93VFF+du61H
	 d4u7fJ0/ZRpuAr2WY1ibI+dqfqwwudfBHLlH8zDEE+50zlqN1EfJrOtzKK8GZkSL8nnpn
	 m4GuGDqirvxmhuINe/mWZjq0wR15Mk4QoKw6nmYfKWz2mwQcP1iuev7fq16H/qXChyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9C8606A330
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 23:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k6BIKblQ
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso474148d50.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 15:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796774326; x=1797379126; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=k6BIKblQwSQY06Osce376X6olBcjtsjuv22PDOjDDRowWrxHr07FWr5Cox6gELgsjw
         P3KHdiAW1SrU8CCqDvYJZwkc3fLT+83suM887JTIsmd129yXwSIKRxakh9qTiVgYc1NP
         JT1deJ6GAYhhKtx95Ab5yF4Wri/QkJ43VUqPgxoBEsi4P/aNqZEUGE5lXSzRB1DCG1SN
         KQ2QWzdHIq16bDQFfJj1yMOKZZ7NAafnsTrdrhYn1YgCn+rJpciI7aFsGTyv+EAbyFfq
         rSMii33XikfVAVkEf6uUtjTPoDoHfcMXUXemhc8JguYMOCrolD7poPuFnbxtg5olp6dA
         ACRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774326; x=1797379126;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MPLFM/44gBsBQ/9M9b2V3iLN2pJ/pMGHkPBk9uhtLP0=;
        b=fQzpQYisvTWovhnOf/AR18VymAV0SEb6KTfjveBVoKeFyHdm+fj97bl8EdpzG1NyrO
         NKeNfFNukd9IFIw7yfoTHvVpH8aF0EFORjFcY2UPV+CkDFUNtsZrXEUYqUsmJfgWqGav
         6jhA7mxkp/OiPwtG+ubUcPgDromm64CG0niQ3LJUoUWXDymbKQjV45Wh8SDcTfEngadn
         rwpLo6FevjOi4SxccaQl6fdLauuwVZT/h9GqsC04Wr2tu74095c+ll5ieeOyxNylynDQ
         5/GPcTWUgwqYcHBMIk0SknVUWzZaUbFeXrXthAuGb6mRFI+UFpb3zOiK/tdiHOBBnBC+
         afoA==
X-Forwarded-Encrypted: i=1; AL+hErGAdQsrS0bKI8LJmQ3CQ9mRe7UShQ6z6VaJbFUNYcPr6Z2UG1frhYoaEHgIH4akWONmOQjnhCvqLgQFcgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnmwfdTYaNFibGzH+9ncdYU8IbDN2bSZBJ2oguB8gjclQ7iwQm
	bpqU+4eCLzNqgrus2DjVuJx5lh+Sxn/5Mjs+qvL9fz47vScw3xk9uSBkvlchwt/q39n5
X-Gm-Gg: AZFdTZd9AGU6wkzBeYDqpRhwQzclf6KunUFf16SeUtrjI94MI7RhmsnTyYQ5TccoOkd
	buNIDAAZPdhJ3lEcLQlnFEaBptqBIPPqWAZkPYpFKh7bBuzXJpCbmpIFHO88WZV3wY7N1I+vbW0
	IV+NHwftucPa5W3IstilnU96LaqihMO3eui5/0DOR8KFumv7EQZiD/PDHOn7qa43zkv5UrmBfD8
	n75XH9ofHjcthShtnu5freae/qGPbQh2IV4edXg7tJgTk4vL9r27G9uanIlqfGNJeq5USngltwl
	6+hGPXi455/L1rNz9yw7Tahm6H6t13W9Rc8DpD9fTudY3+TrDY/Xhz4P3/NCWwrXGyOFsKQso3D
	hKupzgoLwnKjkc89tIxvwOTk7EphuUZ1e3KuYzFDkq0DjihPqELBwumKDbpZruWb2Lj3RgqueR8
	wI8aDgvhvDawZFvKu/sofIj/7MuKtdvmbSFRRQTfh3H4ucEK1Jdd/D3fbP9wI3KuSOaGvunNP+7
	pY6S5fT+LEc1keGx5AlxKQ5zSlR5crdnpGSv/yQroFDPsubgZscqBgRet9pO4oR35A3K8UPLpC2
	lO0+1jDatfkCNDPBUNojhqfhMHf7M4ao2d1SEGwOYV1kiaLxFnTYcRZlfwfvpFvNWhD1TGXU
X-Received: by 2002:a05:690e:1382:b0:67e:8104:6765 with SMTP id 956f58d0204a3-6802dae3386mr293491d50.89.1796774325582;
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Received: from toolbx (104-53-165-62.lightspeed.stlsmo.sbcglobal.net. [104.53.165.62])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c36a06fsm558362d50.3.2026.12.08.15.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:58:45 -0800 (PST)
Date: Tue, 8 Dec 2026 17:58:43 -0600
From: Andrew Halaney <andrew@amutable.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tty: don't spin in set_termios() when a signal is pending
Message-ID: <axiWsNJmlqQSpsFN@toolbx>
References: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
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
In-Reply-To: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>

On Tue, Dec 08, 2026 at 12:37:27AM +0100, Christian Brauner wrote:
> TCSADRAIN and TCSAFLUSH make set_termios() take the tty's write lock so
> no writer can sneak in while the termios is changed. If someone else
> holds the lock we sleep in mutex_lock_interruptible() and if
> tty_write_lock() fails we jump back to the top:
> 
>     retry_write_wait:
>             retval = wait_event_interruptible(tty->write_wait,
>                             !tty_chars_in_buffer(tty));
>             if (retval < 0)
>                     return retval;
> 
>             if (tty_write_lock(tty, false) < 0)
>                     goto retry_write_wait;
> 
> But wait_event_interruptible() only looks at signals when it actually
> has to sleep. If the condition is already true it returns 0 right away.
> And for ptys and virtual consoles it is always true. Neither implements
> ->chars_in_buffer() so tty_chars_in_buffer() always returns 0.
> 
> So once a signal is pending wait_event_interruptible() returns 0,
> mutex_lock_interruptible() fails right away because of the pending
> signal, and we go around again. We never return to userspace so the
> signal is never delivered. That includes SIGKILL. The task spins in the
> kernel at 100% CPU until the writer drops the lock.
> 
> Freezing doesn't work either. The freezer sets TIF_SIGPENDING as well,
> so the task starts spinning instead of freezing and freezing its cgroup
> doesn't complete until the writer lets go.
> 
> And the writer can hold the lock for as long as it wants. A writer holds
> atomic_write_lock for the whole write() and sleeps with it held when
> there's no room. That's the case when the output is stopped with Ctrl-S
> or when nobody reads the master side of a pty. So any unprivileged user
> can do:
> 
> (1) Open a pty pair and never read from the master.
> (2) Fill the slave from one task. It sleeps in write() holding
>     atomic_write_lock.
> (3) Call tcsetattr(TCSADRAIN) on the slave from another task. It sleeps
>     in mutex_lock_interruptible().
> (4) Send that task a signal.
> 
> and end up with a task that burns a CPU and can't be killed. That's a
> DoS. It can also happen by accident. stty(1) uses TCSADRAIN and
> getpass(3) uses TCSAFLUSH. A signal that hits either while another
> process is blocked writing to the same terminal is enough.
> 
> There's nothing to retry. tty_write_lock() is called with ndelay set to
> false so it can only fail because of a signal. Return its error like
> its other callers do. The signal is then delivered on the way out:
> SIGKILL ends the task, with SA_RESTART the ioctl is restarted and goes
> back to sleep, and otherwise tcsetattr() fails with EINTR.
> 
> Fixes: 094fb49a2d0d ("tty: Prevent writing chars during tcsetattr TCSADRAIN/FLUSH")
> Cc: stable@vger.kernel.org # all LTS kernels
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

This makes sense to me and is easy to reproduce based on your
commit details. I can easily repro in qemu and with this I no
longer can:

Reviewed-by: Andrew Halaney <andrew@amutable.com>
Tested-by: Andrew Halaney <andrew@amutable.com>
