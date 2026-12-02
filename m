Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228255;
	b=UszGDcmMB8ErfLAy1xFbG77o/QcZQEgMO07yAiNr+66qInpWNPorU4rDsK01oa8iEYox
	 OKSSv+o7qwv7puOou464v5962SYCaT7swDEl+WJNJnNzcD1pfYwUIwz5MEt/W3476Q45x
	 MS1lQFRSRVQ7la2oPau7VwgP/7PZVqjlqW4Qy4bop405XMVudN7C45zTSembdjj23mV+T
	 lNuxw8wxGd3iAIjNu6bGwSoRT4npSyHw45OtShXmF04PvCOcb2QDGdYPCSZNoRn6Lja3E
	 lGITeqcqLfw4xr4dP7q/2rvkpqnFwPHHjju3P4CllHIikEIZJQ+0ctr8RRz4OOfcqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228255;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=U5nZAREMW5DCBiyJA/JToXTl1InlspsWnSs1lB2VtLk=;
	b=Fn/z0YGcQ0ZcRGVRkRdsRK3BBiOyjtGkgiDSARajA+IHeMNsU8HVWofw08urNwhbxaQI
	 5qzsVUxd9kSkr2xqGBYez/QQ6M24aYR36QVfeg0H2/qIm3TU6CNGwBvDrRzBFBZrUg8RW
	 A3dmOcA4vpdlqIMSHLEvYCA3khKPePvHJFmf/1Jk0pgeEKcCrqkO6WcAtcPyIM182OF0W
	 phIfR3n1/vYyZnyr+eZOK3LdgEygMy6vDaeLmZJaBWJBsWOps2fjxWJ/E6fIYEzN9m9id
	 +/en27bM2RYCoGKDhvZBYIeT8gM6dvAcAbaFeMwOzQqh67UYpbPbq7JSbKO5gMEF7WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=Qvf1rvdW;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C3A606A325;
	Wed,  2 Dec 2026 16:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C3A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=Qvf1rvdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=U5nZAREMW5DCBiyJA/JToXTl1InlspsWnSs1lB2VtLk=; b=Qvf1rvdWaYQ2TYsUv+Qtlz/rhX
	A8+23uToZ6XV6yqQ9Z5bV0iSp2bn5HD2dlBVKTGejXHW6hcK3IW+TruLkHEd4UDoqPri5iQboKafz
	Np6+YMtmnVY3J5k5aWvXqXk4H7sR6W4Upvewi+oGBGLpBrpjEV5h4wh3vIDUh6O0u+LY=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xYn1Q-000000003dH-04S3;
	Wed, 02 Dec 2026 11:17:32 -0500
Date: Wed, 2 Dec 2026 11:17:30 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, Paul Mbewe <paultyson.mbewe@ziehl-abegg.de>,
 Joachim Knorr <joachim.knorr@ziehl-abegg.de>, Martin Fuzzey
 <martin.fuzzey@flowbird.group>, Luca Fresi <luca.fresi@bithiatec.com>,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH v1 1/2] serial: sc16is7xx: Drop usage of
 <linux/mod_devicetable.h>
Message-Id: <20261202111730.5e65c2fa6f4d1122704799f5@hugovil.com>
In-Reply-To: <000a0bfa98500f315a49fd4780e9b4e193f12840.1795601260.git.u.kleine-koenig@baylibre.com>
References: <cover.1795601260.git.u.kleine-koenig@baylibre.com>
	<000a0bfa98500f315a49fd4780e9b4e193f12840.1795601260.git.u.kleine-koenig@baylibre.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Spam_score: -2.0
X-Spam_bar: --

On Wed, 25 Nov 2026 11:08:38 +0100
Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> wrote:

> drivers/tty/serial/sc16is7xx.h only used of_device_id from the various
> structures provided transitively by <linux/mod_devicetable.h>.
>=20
> The consumers of drivers/tty/serial/sc16is7xx.h (i.e.
> drivers/tty/serial/sc16is7xx{,_i2c,_spi}.c) only use of_device_id,
> i2c_device_id and spi_device_id. The latter two are already provided by
> <linux/i2c.h> and <linux/spi/spi.h> respectively. So it's enough to
> replace the broad #include by <linux/device-id/of.h> in the header.
>=20
> This reduces the amount of transitively included headers (and thus
> useless build dependencies) a lot. (Supporting statistics on top of
> next-20261124 for an x86_64 allmodconfig build:
>=20
> 	before:
> 	$ wc -l drivers/tty/serial/sc16is7xx.i drivers/tty/serial/.sc16is7xx.o.c=
md
> 	  71313 drivers/tty/serial/sc16is7xx.i
> 	   1387 drivers/tty/serial/.sc16is7xx.o.cmd
>=20
> 	after:
> 	$ wc -l drivers/tty/serial/sc16is7xx.i drivers/tty/serial/.sc16is7xx.o.c=
md
> 	  70392 drivers/tty/serial/sc16is7xx.i
> 	   1330 drivers/tty/serial/.sc16is7xx.o.cmd
> )
>=20
> Signed-off-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>


> ---
>  drivers/tty/serial/sc16is7xx.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/tty/serial/sc16is7xx.h b/drivers/tty/serial/sc16is7x=
x.h
> index 9c584d6d3593..fb3b23ae2aff 100644
> --- a/drivers/tty/serial/sc16is7xx.h
> +++ b/drivers/tty/serial/sc16is7xx.h
> @@ -4,7 +4,7 @@
>  #ifndef _SC16IS7XX_H_
>  #define _SC16IS7XX_H_
> =20
> -#include <linux/mod_devicetable.h>
> +#include <linux/device-id/of.h>
>  #include <linux/regmap.h>
>  #include <linux/types.h>
> =20
> --=20
> 2.47.3
>=20


--=20
Hugo Villeneuve
