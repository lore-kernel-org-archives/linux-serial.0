Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753333;
	b=Y2Ut4quPzqKWaY/YaEKIvBHEF08Tk972WeMqW9HZtr4wme74W5w81E3h9UFemFXmpBsk
	 vxMZGnzQCdwC3DikFCAviI9dW63tAAkOe+nKrimT9YIjXmh5ThnYxBM7teXDuQhKpc7HV
	 VbCq6UE3EWG09u0DGf0YwyEhh0D10LEDJ/5tiCcl+jGZJ806fgcXu2EVsEV3Ta+R5VvYE
	 zNOM4XodKk/T40a0jCUJbYvsAbDmWn3biJZFs2P1+HKRW5V37iHq/f9xU2yTfodtdtRkg
	 cdwppTb6MGM+yGdiUFhuY9iVkx8UB+4gBvTvqOUJojLYb0/3sy3hX+IP7pUIya++Qtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RsVnuGfs7JAoPneLxGKz8uLREexOfwZfr3D/sVPCkO4=;
	b=Qzm5Qbvy1QXSAtvp1i04qkx8xZYTHz2W6Yh4D8h8qxtrkGbws0JK0fimULrhpwsD/GxQ
	 lOLsz24QYIHQnYtcWUGsTPc+M8b0pSVTtpBOpaMVONZcFRyI1H3ICCQY3QZgM+7aj5hiB
	 Y88XL3zvH+EAQfeLcY3sKXNJXSzb4hYgNt4AAv0H2BB9qfWgd2UTzu9JRC8ahJ4kwbIp1
	 HUJ/oSLf4PeZp3iN1XcPBN0YtLvAtnTygNjCAjyqQEpM3K1eq3Nq+14dCcdfyvULWXyUM
	 YETKYlwls2RxYMl0pLarJccbEh/3WNoJAzAOdOIcs0Rm0oTNbD2unAH+14RDUoCMwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q8/6cl86";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4E4606A31D
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 18:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8/6cl86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617031F00936;
	Tue,  8 Dec 2026 18:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753333;
	bh=RsVnuGfs7JAoPneLxGKz8uLREexOfwZfr3D/sVPCkO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q8/6cl86ftLioSm8Rg6+vyESnOmXMXK6Z4i5a71Aaf9LEG9rE/mtIOxRJjPzWaX2y
	 ILfOCaPX2L/GC0g4VRo43qFbDNS6hJC40EkkB+pIaz8300/rGn+j30e5ISb2DNLeiu
	 Xyk1VkKgeCH/sSFpcXFD8SmdfVR3wwY1+u9h7Vjr4QBVos2IE7LQ/rFc58LUP/S1dh
	 Kh9DvKAhWr8Gbk/SMdu76ABq0sxB78HghjFe5Hyxl7dgR5JZvpuHh7GPLPiDQcYvDq
	 bes4sQVsGY9AjE1IHlKHJnutbr4yDVqeQ9AajuMa7BgnBz8ASED6qBCRMA7SvTcRfa
	 j9Eij21xcoa7w==
Message-ID: <sashiko-outbox-257225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/7] uapi: serial: define framed transmit message ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-1-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
 <20261208-submit-serial-framed-tx-v1-v1-1-07c7754dbdee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:08:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] uapi: serial: version fields in framed transmit ioctls trap
  ABI evolution
--

commit e5c6f5e729233f6f9028fe88328ac25785133acf
Author: James Hilliard <james.hilliard1@gmail.com>

uapi: serial: define framed transmit message ioctls

This commit defines the TIOCGSERMSGCAPS and TIOCSERWRITEMSG ioctl numbers
across generic and architecture headers, along with their UAPI structures
in include/uapi/linux/serial.h for framed serial transmit messages.

[ ... ]

> diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic=
/ioctls.h
> index cdc9f4ca8c275..0e665b5f7ff8c 100644
> --- a/include/uapi/asm-generic/ioctls.h
> +++ b/include/uapi/asm-generic/ioctls.h
> @@ -81,6 +81,8 @@
>  #define TIOCGPTPEER	_IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816	_IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816	_IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS	_IOR('T', 0x44, struct serial_ioc_message_caps)
> +#define TIOCSERWRITEMSG	_IOWR('T', 0x45, struct serial_ioc_message)
> =20
>  #define FIONCLEX	0x5450
>  #define FIOCLEX		0x5451
> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc283..d80260883d6e2 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,50 @@ struct serial_iso7816 {
>  	__u32	reserved[5];
>  };
> =20
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +#define SERIAL_MSG_ABI_VERSION	1

[ ... ]

> +struct serial_ioc_message {
> +	__u32		version;
> +	__u32		flags;
> +	__aligned_u64	transfers;
> +	__u32		transfer_count;
> +	__u32		completed_transfers;
> +	__aligned_u64	completed_bytes;
> +	__aligned_u64	initial_guard_ns;
> +	__aligned_u64	timeout_ns;
> +	__aligned_u64	reserved[4];
> +};
> +
> +struct serial_ioc_message_caps {
> +	__u32		version;
> +	__u32		flags;
> +	__u32		max_transfers;
> +	__u32		max_frame_bytes;
> +	__aligned_u64	max_message_bytes;
> +	__aligned_u64	max_guard_ns;
> +	__aligned_u64	max_interval_ns;
> +	__aligned_u64	max_timeout_ns;
> +	__aligned_u64	reserved[3];
> +};

[Severity: Medium]
Should SERIAL_MSG_ABI_VERSION and the version fields in struct
serial_ioc_message and struct serial_ioc_message_caps be dropped?

Documentation/driver-api/ioctl.rst advises against version fields in ioctl
data structures, recommending new ioctl numbers for incompatible changes.
Because TIOCGSERMSGCAPS is _IOR (output-only), userspace cannot pass an
expected version to the kernel.

If SERIAL_MSG_ABI_VERSION is ever incremented, returning the new version
breaks existing userspace validating caps.version =3D=3D SERIAL_MSG_ABI_VER=
SION,
while keeping caps.version fixed at 1 makes the field unable to advertise a
new version.

All three structs already include flags and reserved fields for compatible
extensions, and _IOR/_IOWR encode the struct sizes, so removing the version
fields avoids this ABI compatibility trap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-submit-ser=
ial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com?part=3D1
