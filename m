Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657645;
	b=cEwmONYDGy4ov6VLKCubdyydbeiZtmCajc3S91JGW6skVIhW5LJv4pOKuSkITm65HUz7
	 p5zgXATx1pJc/+aw9dkDuA0ArM+rEV62N/3OYzEJhvkNbmtApGNTDjY6sBUS6l3A7t4Sc
	 UPoDMSsBVMdQDrOlD0iuSrbPZymG3KRNkMedEyHf3OG3wve8g4VTE3RV75dYEybgbBrgi
	 dWizcvPjv2sE1AbBoNoXbkdroJgMSfZbX3nl19swXvjwJyjeqSrm1N40sd1g0iuXkDGWf
	 LEMsU5aAGDt+2PDwDlWk8GaU9Vef+BAe8rFi6MV8VCDsMfFtL5JGwMcvUDv1EikE7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dTMg8hM+VxkSEQjNynqWa7hSKWVDlpb/FjFBU4eS6hQ=;
	b=HyGM/xFu2TO7UTQu+ebjJGbMEhV5T0z3DfN7O+nGBLaolhjTW5AGueU9rk91bojcXbNv
	 ur7wLUsJQkPqfX6x7ruBBHQxFt/ZTZvf0PsXzi5ZPZdIo6F24PaAgN6KOBO0ouBPykENT
	 VUKOX59GqnxHIxSoCVaG1WAS8UXsXM5ODyOSvBP25cXg4csgIRhrDoThcqazCYx54cLGP
	 9oVeFhtHYCNT2A5wvaEUsB8qvfQJWKf4AwtVLURGocLGNZAfyL9bLzaTTva9zHn2Bz2tz
	 mpoWBHZxuXMGkxaW1f0JdlREvcG5Ai4/+A28V64vlvwdoGVV4G8pE3nuRFM4sSiemPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMP876Vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CF4606A32D
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 05:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMP876Vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3111F000D9;
	Sat, 19 Dec 2026 05:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657645;
	bh=dTMg8hM+VxkSEQjNynqWa7hSKWVDlpb/FjFBU4eS6hQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMP876VqiFN1bjK8+E/9nUOti2GS0brlJ0aHXc39S79rxhb5ykZno38P3NCusoiU9
	 NAaaiYRB7XAeFy0sESMQwuhw1jW4yVhO9qcCuWqWoh0Ofbo8Q7g1njxIxT8y8AT6FT
	 aoTOkJxTO25mcI5JWrXl8A3blZ5xmmRTVlXwI+9uBEsyt3YROTP5CR4djrfloNxVXo
	 YjoRsZQeUXY5y7BxM07aDyLiivcWhqQC1QVqnivxoMUf59sJn3xg5Bk4rb7Yh2Dgb+
	 l6Kwafzsm4qLgMeED3EDNWXdIyt0pX36k6FOtwblPy+hMw5gvN3TEWRaJPgZ2xIYXk
	 5d7mnDN123JGg==
Message-ID: <sashiko-outbox-279036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 00/15] serial: 8250: serialize DMA cancellation and
 RS-485 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com>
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
Date: Sat, 19 Dec 2026 05:20:44 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 6, 7, 10, and 14: no issues found.
- Patch 2 ("serial: 8250_mtk: keep the APDMA receive ring private"): 4
  potential issues (1 High, 3 Medium)
- Patch 3 ("serial: 8250: prevent DMA callbacks from restarting..."): 1
  potential issue (1 Low)
- Patch 4 ("serial: 8250: keep RS-485 direction through TX DMA c..."): 1
  potential issue (1 Medium)
- Patch 5 ("serial: 8250: serialize live RS-485 changes with tra..."): 3
  potential issues (3 Medium)
- Patch 8 ("serial: serialize asynchronous write wakeups with th..."): 1
  potential issue (1 Medium)
- Patch 9 ("serial: 8250_omap: serialize RX DMA completion and f..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 11 ("serial: core: restart pending output when the port b..."):
  4 potential issues (2 Medium, 2 Low)
- Patch 12 ("serial: 8250: drain canceled TX DMA before reusing i..."):
  7 potential issues (1 High, 4 Medium, 2 Low)
- Patch 13 ("serial: 8250: retire canceled RX DMA before reusing..."): 9
  potential issues (2 High, 5 Medium, 2 Low)
- Patch 15 ("serial: 8250: defer DMA cleanup if a channel fails t..."):
  8 potential issues (1 High, 5 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2-5, 8,
9, 11-13, and 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-submit-ser=
ial-8250-dma-cancel-v1-v18-0-02f62c3f636f@gmail.com
