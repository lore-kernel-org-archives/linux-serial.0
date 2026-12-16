Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426212;
	b=Q7xj+ordcoaM5tCjQjg/jvuWoRZm3u8V4EAM2A5ijslNnlIAggSwXfgmc74MKj3mQ7dB
	 O9KP3/9bRZ6RwhpK+7jELotFX2u8ug90rolVYQTeg6byzEbNzP0QE4CpmRFT3XQzuqPQy
	 kxnNDLywEen7akNhqjR8wYtnEJCxYUFX6K73Eq6yIBZbMn2nCsdmWgbxEDhaNYxl2wAFG
	 Zm8tDhPQ4xO74myECWIwGT4L85RGzOfwSCL1MiTnuAZ/gzCk9nlURYcEYj1GygYuMpPcO
	 q8Bv7oVmYmdJPmlq5xT6WG46SCVUGfqiWexadi5GeF+XK2YbmGtirrTxsipmXbsSziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426212;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Et4/yrYmPaynFyrX8ZUuNpgR/X39kcMSyPkTkblDQGo=;
	b=M1wgkM3fUU/JYLfD5ONO+LNnHOe4mz0L5ZrX31tGYLQ3utOQ3RXRgKvKh9oR3xD5ch6c
	 rVwoTjMAtFM9D5noDvdTtgsKcSPKznzT3yyJjtlAu9yKwEzMNCrNbmMbJ4jRSf+xDU7te
	 F3VeJnCLsiQpPiwdALD52+E9lodzFjulpt2iNjsXGt5yRJOdhugaJBLzNnVG4N1O06pua
	 HCzSWNov2xBzJJFy2Mw2pCiWhik51TqDNRo3b7Km2CvW0vuhlBRtfV4naN3SIuPnIUgNA
	 02ao/3scKPrd7Mx5/Tdi4wuOWVM/Fsm6jyLsXfL9Lt0fbR1KeyZPsleHRIoPjjvFrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGYxrSn+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F3A606A31D;
	Wed, 16 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGYxrSn+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7CB1F00936;
	Wed, 16 Dec 2026 13:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426212;
	bh=Et4/yrYmPaynFyrX8ZUuNpgR/X39kcMSyPkTkblDQGo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGYxrSn+PplneoISTvpRVWYzGbhI4fnyi7zI+IXz/uFf+HhFme8Hfhhax6kuumKkx
	 QlI/WSpXH56ter3wt3KB1LIiMZCDbyC8x7HI691j9rOPHp8sj9dsRt12Vjk42dciB+
	 9RkJzhSOV4KBlPtnhW2U10htCYFZjMyle9w+P/Ms=
Date: Wed, 16 Dec 2026 13:49:12 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, jirislaby@kernel.org,
	dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <2026121620-gallery-stoppage-0cf0@gregkh>
References: <20261216120825.1396323-1-evers_chen@163.com>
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
In-Reply-To: <20261216120825.1396323-1-evers_chen@163.com>

On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
> Hi KGDB and serial maintainers,
> 
> I see intermittent GDB connection failures on unmodified Linux
> 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
> kgdboc. With nokgdbroundup, the outcome appears to depend on which
> CPU handles the UART interrupt relative to the CPU entering KGDB.

Has this ever worked?  Sharing a tty is generally never a good idea, and
usually never works.

thanks,

greg k-h
