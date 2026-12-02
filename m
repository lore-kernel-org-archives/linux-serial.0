Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223682;
	b=AmP04BdMYWZzPiuTAibtumJgka3vcmHpfLPopXEXdGFEVBkzGly/BajHJ7I1SiAP+++P
	 IEWDCnupD+57gMXRJqbZKVKaYvphBBDr2gnGxrRyxOjZUbjb3TKLf3tG60h3xa9Y/68BJ
	 wHghlA3e5+eubjT5Rk+JLYJ2S0dmK3ezdtA/aeLGYR8eMVehIx00xe1UOtNc1dZ6SPNcv
	 CnEhkpzcUhjrv6ZYSs0k4jEa8pXh3EJYvEnc4fb1cmcE2/FcnwrJtfK8P1VmwFt2EwX/n
	 Xrf5SQIcJxL74SPbl++4ii7UNn7k1SuMJvHAkhPe3upA+OuPzSlfW427YnJYLdZPtJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223682;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=EAAr1RIGTONflUNFpvOU5u7kKvLbgMfiJ0WBVDPDklk=;
	b=a/0ZrgfRDugDUeD3y6sYoZd+yFEHzE9C1X8w/mUt5P7Wn1/FgyJR1V9h2ChpCEEZ63JL
	 McGrXEeN0vnSHmksH+FyduSWnfB3Lq0ZhpMtD1kuX+8peCckMGZzOK4Bk6u1neqp6hJbX
	 CJPdSXbqinVlJ/FdjmxVk7ee6JKoZ6/tuAcepE9O8z4uoJst0zjKhEAtonnka+uYHq0Kq
	 wq8a5jT2WTwcXdEV+gsoyj/LsbZX00RiYO9cLf49sOalbeSDM47JNf5rczHVnwDnuul6b
	 mb8a3Q5ZpPk09dEwr3Kx3H8e1ftTm9UZuMr06v9GtLlT6JEO4efS75DB8qcH5yCBCHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=mZYgPv6i;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B173606A329;
	Wed,  2 Dec 2026 15:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B173606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=mZYgPv6i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=EAAr1RIGTONflUNFpvOU5u7kKvLbgMfiJ0WBVDPDklk=; b=mZYgPv6iez+uPDLCXPXg09EkVr
	palnydZH0Ox905kO/rtTilltwc0CHE2dJ2JBTOTEM4+frEOOFdc1mMSy3mwi0xJd5RzloG/dcC1Jj
	yrKD+CKyICJuR0Wfc2OX1kODyka2vMZEAJMNgp3IlPdbYfHevZ2Iw4L1zkjaO3jwnr/8=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=chambers)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xYlpY-000000003Ck-0UE4;
	Wed, 02 Dec 2026 10:01:12 -0500
Date: Wed, 2 Dec 2026 10:01:09 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby
 <jirislaby@kernel.org>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, Paul
 Mbewe <paultyson.mbewe@ziehl-abegg.de>, Joachim Knorr
 <joachim.knorr@ziehl-abegg.de>, Martin Fuzzey
 <martin.fuzzey@flowbird.group>, Luca Fresi <luca.fresi@bithiatec.com>,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH v1 2/2] serial: sc16is7xx: Drop unneeded __maybe_unused
Message-Id: <20261202100109.b4bc2d670dd69b374ff5921a@hugovil.com>
In-Reply-To: <e9ebc84efca3b347bde38e6134669259edddfbbe.1795601260.git.u.kleine-koenig@baylibre.com>
References: <cover.1795601260.git.u.kleine-koenig@baylibre.com>
	<e9ebc84efca3b347bde38e6134669259edddfbbe.1795601260.git.u.kleine-koenig@baylibre.com>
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

Hi Uwe,

On Wed, 25 Nov 2026 11:08:39 +0100
Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> wrote:

> With `MODULE_DEVICE_TABLE(of, sc16is7xx_dt_ids);` the array is used
> unconditionally since commit commit 5ab23c7923a1 ("modpost: Create

Only if you need to send a V2, you can drop the second "commit".

> modalias for builtin modules"). So the __maybe_unused marker has no
> relevant effect here and can be dropped.
>=20
> Signed-off-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>

As a side note, unrelated to this patch acceptance, I notice that
these drivers also still have __maybe_unused and could potentially also
be fixed?
  clps711x.c
  max310x.c
  sh-sci.c


> ---
>  drivers/tty/serial/sc16is7xx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/tty/serial/sc16is7xx.c b/drivers/tty/serial/sc16is7x=
x.c
> index dbf38825a78c..afedb89018af 100644
> --- a/drivers/tty/serial/sc16is7xx.c
> +++ b/drivers/tty/serial/sc16is7xx.c
> @@ -1745,7 +1745,7 @@ void sc16is7xx_remove(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(sc16is7xx_remove);
> =20
> -const struct of_device_id __maybe_unused sc16is7xx_dt_ids[] =3D {
> +const struct of_device_id sc16is7xx_dt_ids[] =3D {
>  	{ .compatible =3D "nxp,sc16is740",	.data =3D &sc16is74x_devtype, },
>  	{ .compatible =3D "nxp,sc16is741",	.data =3D &sc16is74x_devtype, },
>  	{ .compatible =3D "nxp,sc16is750",	.data =3D &sc16is750_devtype, },
> --=20
> 2.47.3
>=20


--=20
Hugo Villeneuve
