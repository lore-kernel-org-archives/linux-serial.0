Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980013;
	b=rEAt/OM9eYCk7J/hljhr5i60gxXcZHxVMXV88vUuXtF5J5dBb647fs/S8BgndIL2A1OY
	 Hh4m+jb7x2aVDh6yE5p4gIwRxKlR9zwwEyfHGzeNWVPmh8NBjb6L8w+GvBsHRxd6EkQ4z
	 wxEIgCx/BlVskGfar4ZBJNb61QNt1UeifHi4WwfKQfWz8ES+bK1+ExWQIwDOnq00rekvv
	 trsC2MrGEP5xMLpjlZmp0TvAlhJ5edVlCQvZ4subjoW5VTtGYggMvqmd/lliwTTgCCeoU
	 k78SGnGtofPepbE6Tb7Pft+u7WKgtFA1Svmh2V5abQrSCBTC/1KIKVWUbPNd4S2M9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aLqaVQ59bINs59zksVH/P54aElEo4p/BFWZbElK9APk=;
	b=u3njWzDXvaIQMNuWye79ljHXqr6RQMu3n1/qb3UHFgsVTr4xiZDanWUb7rL3P504c78K
	 ovd+npKP7MKmZJJcXoaNrplnsq1Me+/wSSduwcLx1kk5RNyM+6S2xkBpBQauJIcEK0YA0
	 m89t9V4Aoka4T+InNM7mDCFrFDEOA1r8gG/oVqEt1pt7Aj2I/jxUucI/JIIGrWoR45Ino
	 h1yGiRCWE6Xp6J4dsY4/idqR1UFEWNMPq4vofFAg4JIc1ZoP0Hjqp0h2wI/n72dNDO1t+
	 tM9q9CYvv0UHwRMNcEvxIdbwL4QUT0ChlOB1fHR6ALKgi59N2YIBT+xhxh2qJwgjGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bC7Z6jfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEDB606A31A;
	Fri, 11 Dec 2026 09:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bC7Z6jfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D551F0092B;
	Fri, 11 Dec 2026 09:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796980012;
	bh=aLqaVQ59bINs59zksVH/P54aElEo4p/BFWZbElK9APk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bC7Z6jfJQhO80ntfD/eWVJBy/52xwZAffPzWbUfwuF1WZO6U6gbJxoHvL0TeuotI2
	 foR+ZZj+bLGGV8+X0HkXqOVr9nuMm8g1xjT4UEfSjXrFyHd4GE95+WHIuOKKLLFpVf
	 E0dEGsWHRVz7KXiUOs8g2McM2bRw1FpSCrVMzRAg=
Date: Fri, 11 Dec 2026 10:06:48 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
Cc: sindhukapuganti@gmail.com, krzk@kernel.org, peter.griffin@linaro.org,
	alim.akhtar@samsung.com, linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Message-ID: <2026121133-cable-bulldozer-e644@gregkh>
References: <20261210204718.290615-1-sindhukapuganti@gmail.com>
 <76c5902b-8bf1-4c8a-941c-cd43a2f44b02@kernel.org>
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
In-Reply-To: <76c5902b-8bf1-4c8a-941c-cd43a2f44b02@kernel.org>

On Fri, Dec 11, 2026 at 08:51:17AM +0100, Jiri Slaby wrote:
> On 10. 12. 26, 21:47, sindhukapuganti@gmail.com wrote:
> > From: sindhu Kapuganti <sindhukapuganti@gmail.com>
> > 
> > The clock name is generated using sprintf() with a u8
> > clock index. The existing buffer size may be insufficient
> > for clock indices requiring multiple decimal digits.
> > 
> > Increase the buffer size to accommodate the maximum
> > formatted clock name, including the null terminator.
> > 
> > Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
> > ---
> >   drivers/tty/serial/samsung_tty.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
> > index 7ce8f2f993e2..2578924680b4 100644
> > --- a/drivers/tty/serial/samsung_tty.c
> > +++ b/drivers/tty/serial/samsung_tty.c
> > @@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
> >    *
> >    */
> > -#define MAX_CLK_NAME_LENGTH 15
> > +#define MAX_CLK_NAME_LENGTH 17
> 
> How many times will I see this.
> 
> NACK

So many :)

It's a nice "test" for dumb llm bots...
