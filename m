Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332728;
	b=IysIjB0qBKA64bUwCTMzx8TSRVrSa5k/AlhPY6sYOLyv3m1A8qjlA3r4hPYym+R6EZtI
	 zM0qFOSuuDeFOVgry3MyX6Uc4kXvqFMVKVxnypAihfqyRb6xkY0LQaAkJvbSTD9UHeQnW
	 ZTK750S6liW+2HOqJf8oLUy8JfZTqskPsW16EkspPUbu+2M2spesYPy8WAEuVoFzdDpd1
	 zc+wWub8eLDjeh09CAaIsf0fSFn+hjixryYl2ZClNoK8cPDQkWM/A+mdgApmWRZTjwqxh
	 A67AQJBKPATuuxZoPn2ZSuxiC4nNLKAN4sfy+Q9T1ff9ShxUnmG+AHNMyu/yFuh4QOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332728;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Dzof5qNQEQeoAorDZFYdRN4/FJifAqwY47HwO7FKgAA=;
	b=WzWtUkHhEX3IqGOyMgnbJ7SeWIxrwI8B4Q7T8fp6X5DcR8qf+cuCwDyf6JB+FxSZcLqU
	 /Jt9rGGGfXZiiTr4AhW5u3EUcCQ9TtIJ+YrQ71/9mdPyJ4jNCgKzOwYq8ZB+McA7qiknn
	 KB4IuzVpAusZjEJdc9gnwVdCN31f3EX8hFXaS7HIzziFecQOYLC9jsuMZhcRsVJPxCJs6
	 4FnCH70lbaAFHr97RXlE/zX3ETmxTsPdfsNmqohvF5aCjugNxHm8NFuKM+AVI22ASKXpx
	 dchdpguHRuqWsX6ngSLs+IQUZsIuv9GsafKoNoii+W4hI6Arjijxq+TDBcDTit8vdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFjDsVod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4D2606A68A;
	Tue, 15 Dec 2026 11:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFjDsVod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0E31F01565;
	Tue, 15 Dec 2026 11:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332728;
	bh=Dzof5qNQEQeoAorDZFYdRN4/FJifAqwY47HwO7FKgAA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TFjDsVodFDTKElA2PSWhBP+uoIkQyLD2NikTUm04OK7R6ZJQcEhcjvbsK4j6mazxR
	 8h9UzbkuIA/aBGZeGxFW1yvyR7XU/6hGyioLhXoaUaAAU7QQIFR6y4T7Wv/AOzSTxa
	 lgQ8NcezyMyYklMeeJ/PpfQtZru/qWzP+ZMZO0J2iP9E3aTgHyHcIIBUg2IcBGcBOD
	 k5zaDd/54/BQp+1zA+EgaUzZdK+oGBcso4WoelxaRKM2QcwKEqq2vxwPtuj7wJk5Fe
	 PDx3+AjSWRlDtzdn+RcymsmtZH8bKHskayhMUEXKuLDBDv2c+gmw7Wcw/8nkK+fm5c
	 H7bDCq7p/xccw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xdQLV-0000000CIPT-3Xqx;
	Tue, 15 Dec 2026 12:05:25 +0100
Date: Tue, 15 Dec 2026 12:05:25 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Peter Hurley <peter@hurleysoftware.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] tty: do not drop hangups during reopen
Message-ID: <ayEe9VnG86A1EmLA@hovoldconsulting.com>
References: <20261130161204.5003-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261130161204.5003-1-25031212351@stu.xidian.edu.cn>

On Tue, Dec 01, 2026 at 12:12:04AM +0800, YuanZhe Liu wrote:
> TTY_HUPPED is only cleared after ->open() has returned.  A tty that is
> reopened while still being referenced by another process therefore
> remains marked as hung up for the duration of the new open, including
> while a blocking open sleeps in tty_port_block_til_ready().
> 
> __tty_hangup() ignores hangup requests while TTY_HUPPED is set, so a
> hangup (e.g. from USB disconnect) that races with such an open is
> dropped: the line discipline and the new file reference are not hung up,
> and the port remains initialised while the driver tears down its port
> data.  The blocked open then calls into the driver with the port data
> already gone.
> 
> Clear TTY_HUPPED when reopening the tty, while holding the tty lock, so
> that a hangup racing with the open is not ignored and the line
> discipline and file references are hung up in one go.
>
> This was found while analysing a NULL-pointer dereference in
> pl2303_dtr_rts() on USB disconnect.  Only compile-tested on x86_64.
> 
> Fixes: d4855e1fc03c ("tty: Reset hupped state on open")

You should also have:

Fixes: cb50e5235b8a ("tty: Only hangup once")

for the commit that introduced this particular issue.

> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

This looks correct, and I have reproduced the issue and can confirm that
the patch fixes it:

Reviewed-by: Johan Hovold <johan@kernel.org>
Tested-by: Johan Hovold <johan@kernel.org>

Johan
