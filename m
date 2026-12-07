Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686949;
	b=NYh0b5WE0O3Ll+35tbg/cDpgzBo+lIM8g7A3FhMlgrfCUtR5me4S5W9Y7oGJKTkwBVQS
	 1U3GlK5/THFx3ldGqI8ni6YSFGTl6Q3rNvInMfbcIIHoROsnXWpK6DYsFFNtinf32fqK8
	 NrW8IT4Gk50ExPRSGZU7w7bLfWk7LA70ZGqDgYvRn6WhGc8kgw0MJqR1LcvJyMYM1qxKN
	 1knR9paNNh5MPg2oovDH5f8QVjK+fyYabm5SPcjw+M8t5cuIYjK5Gt6xmMJBgqSzzJ8Ci
	 p82MSmHn0wlDvrG26JazGanwaF1PkQTOOG4k/kL1WpUYj/shiwWzu9J0oHVfHoKvVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=d+4PIW71LI1X8VazximGMwG6ghBjgfyDcGrG3GZXUfI=;
	b=wCq1MqDfkGmHW3m9297Q6bZ0rNbRMcVfTf8FBbA/oIiX4k5+9uV80p8SRa4f4Xoxlasr
	 anaQRlqUj99K+kMKn0Sv/329EJqAYa3T+2f97mUECulgbHcDXIRPeVzsPlgZe5bxwL1TG
	 3NkvE+uYen+5OiVx6djWmxDxAawV4Vur+MNFGMrwJ5yL53FeiGOJwYM1l9mSY9IReubld
	 knhTJGFTN8DL5MQ4IDPhCBddkc7SBUI8JxyH+5z96E+ALvrwabrrN9AncocQmZihmpktm
	 3D1sIoojipQoKh/w+Pp0rvoZWQnUeOyNOm/PQsURQoOSH2Vjs3nCOsgEE/UOTHGecSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQrzCVIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E388606A31D
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 23:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQrzCVIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18BC81F00936;
	Mon,  7 Dec 2026 23:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686949;
	bh=d+4PIW71LI1X8VazximGMwG6ghBjgfyDcGrG3GZXUfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQrzCVIexS3pa+X3PvlAFfkLOuhXxLmG+N/+tEWGToI7FtwOCMlLfL24b8iCPvN5f
	 tROdwSA+QFTqjdcdkknGNNkavBwDfFJ8pAAMaJSGkJFS0ya4eStV6IU+Droeo9fHn8
	 gcA7adm2UwiQk31+gyn2snKsLJjH4Vyb9sUCPOkfIis5nxNkzkiJjISp+JN8rH9zv0
	 YsphN/R/x9oYGb+9C79yzopvaApuS/9LjO3LnBZK2E9co6oqFGoSkVOnHHT2OVdm7Q
	 xu5w1gAagZ3PXUeZ8Wx8gpE/f9xXXrbrtJd/zPIoxCvHzhslutcsZhQ+6gis8Dr/Q2
	 V3HjBVtrZDb8Q==
Message-ID: <sashiko-outbox-255408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: don't spin in set_termios() when a signal is
 pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
References: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:42:28 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> TCSADRAIN and TCSAFLUSH make set_termios() take the tty's write lock so
> no writer can sneak in while the termios is changed. If someone else
> holds the lock we sleep in mutex_lock_interruptible() and if
> tty_write_lock() fails we jump back to the top:
>=20
>     retry_write_wait:
>             retval =3D wait_event_interruptible(tty->write_wait,
>                             !tty_chars_in_buffer(tty));
>             if (retval < 0)
>                     return retval;
>=20
>             if (tty_write_lock(tty, false) < 0)
>                     goto retry_write_wait;
>=20
> But wait_event_interruptible() only looks at signals when it actually
> [ ... ]
> back to sleep, and otherwise tcsetattr() fails with EINTR.
>=20
> Fixes: 094fb49a2d0d ("tty: Prevent writing chars during tcsetattr TCSADRA=
IN/FLUSH")
> Cc: stable@vger.kernel.org # all LTS kernels
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-work-tty-s=
et_termios-v1-1-508f9914b7b0@kernel.org?part=3D1
