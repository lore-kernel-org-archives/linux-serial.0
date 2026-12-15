Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322191;
	b=F60GVYJqHx49QEI8omuU5qsvlw5S5PNBisj1gJqxccvyYWrqllNInMlja33Vigx2IKcy
	 FM9XPwlI9/nlft85Fd05S23+XWP4MyT8+ig2q+CxK3GUp4OgJH0uCgdJfsw6z+IM0kYBZ
	 9ZHEgGQSXe421pgQa90RjkypavRaOPvfGK3Xzo02qO9gtHon3cBK5/jsTS2MoI51MDv+M
	 tJB7hpBCHHo3x3QOcxXWUE/h/8JUBZreGdOMCNh9RYaVxSG0dwSAdY0UWw7QpwnCLJcID
	 UdHxtyEPRqUdgW0jLn1eF5G9dDI0SLWRitl4wGP8IZTEB1OracJxEm5I+davCsd6MKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DQ3jHTwVWq7QM67m7GbHvsL+gcvUSJh4RNRzyZ2a+wo=;
	b=peWlo4PYx4kCr218JRoIknCkeq6/PRlBOpVYp27fb7yt04BO+U1QWYWgvOYe23TQVZ7O
	 BMHJml7NzPe731ncKYxvxH2z/bhrX2+/qex4lYX5Wqu0LsN5yYDPpw5cx8daDYdYWoCKF
	 /r5kPwNkLt7OBtc5FaIawj3kdza/u0KKQJylyW6R3tQ5SgsKYHhzSi+sgSqajned9zJLk
	 nqQ7zEmj6u/0ID6dYAOhvOJ2dg3WwccWVhLvUS1F7Vbs7eW3G+5MydV44NicaHf9/t01h
	 RrNgG/JVC/DKQavpW2g+TdUgkQn0Q2m5OlTZzObjOTX0EesurNTSjsY3fXbwXiXI2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzLxhtAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D566606A326
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzLxhtAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE26D1F00936;
	Tue, 15 Dec 2026 08:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322190;
	bh=DQ3jHTwVWq7QM67m7GbHvsL+gcvUSJh4RNRzyZ2a+wo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzLxhtAm46oF+s72sjazmuhfPlo6mAukfERpATLOGl9iY94NF0CF4jarNEwmCEBzt
	 WvXgvjOMyP2hgXfDJ+cqoMg58volqnKu9sYpK8Ojp1z7zpCk7sOIcB06Pxy9tmJlxt
	 Iq6rqohwMXaAEW1jHUlGu3g1duK5jZryGeOk6HxWPHN0M7u0wGchq8ACkzYRjeqwyo
	 0asIdM3loOnNeHyk566Zh/dvwn5VAxoFtUu1bt4r21xh7gBLXZ8gJOnu87V4UUoXtY
	 FaafmrEk/u36IgDbzQhCrjGtXFpKanVMnDBy152fBpLfb/cGS5WE4Skjssojx343Ap
	 lpwChkkNI8x5Q==
Message-ID: <sashiko-outbox-270166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: vt_ioctl: use list_for_each_entry()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215080640.44236-1-jirislaby@kernel.org>
References: <20261215080640.44236-1-jirislaby@kernel.org>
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
Date: Tue, 15 Dec 2026 08:09:50 +0000

> vt_event_post() iterates vt_events using list_for_each() and converts
> each node using list_entry(). Use list_for_each_entry() instead. This
> makes the pos and head variables unnecessary, so drop them.
>=20
> Assisted-by: LLM
> Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215080640.4423=
6-1-jirislaby@kernel.org?part=3D1
