Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896429;
	b=GL5lIlj4HqIf5oGJHqxd96uHGyeJNaWopZjiW5r8IzK6misWDoBkcajyBq0mYlj8WUSX
	 UIMucCxKtafNY3oge3AEFt8ImDdLf9JM7gcoFXg952u5kKrfE59LlUvyuxgWq6p4OqzyQ
	 p1VLRug7+pLiOHFPapnZ/E1KZzUpka7U0glOqDlA1dWopgiqFYKspR3+CMcdVt0fqfXWW
	 ptVH++vH1TgqOoq7+IqrO1e6t/VmYfupmnV6NbV+rGDkuX5JcgnAdmzJlXRaVysS4VSGB
	 ZjFZKdmOE/Xgk5qQ+h+HPbP3v8JoXUMPvYK5AsQc2LqZHVHOymRO1EhqHhRg0j+uYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896429;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ocvf4cegmhacyy0F5r6dlCQUS+RLNQENKl9hklXOlN4=;
	b=MFRNdBjO3GGUhrX0PW02RmX9rCGnVAaPBvQTp8o0YG5k6xEiQ9vTzxTtHkXnvV7gVLFE
	 8Za75V1/pCFC089bjO9+386xJuiH/v4sa4tFbnBeCmCvqmq8P/18D3X6mTNroaFJjgL8D
	 QoDsey4sGNM0zTVn7Nr4khuWZmj5xC7gwmSQ03UL1VCknnWse4IANOWHOomGHbHDNwxBd
	 NxTiWZhIh0T7rKtwlE7m53AbMjvrxBzSWD7TrP7G9rkhenvmL6GHS34pHWVQxa+RRnW7q
	 R6YHIr0ng4O5jCuIttkhMqev75ATV74E5wy8+B09D6vy6KKYHCdQyN9eGzkualaAoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnJmjKiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A65606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnJmjKiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADD781F0092B;
	Thu, 10 Dec 2026 09:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896428;
	bh=Ocvf4cegmhacyy0F5r6dlCQUS+RLNQENKl9hklXOlN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnJmjKiGtIBoYUyFYqXVmGlCh42uKo5zBZmWYo+kJPACEWbWpm0D+zlQqIvq797P4
	 0mQAPYVNOvocTJ3ZXYmAEFswk33SyAway8yUSoLjlzr5dSc09EAzOVDPP8avnJ8rld
	 q1A7rU6yBWi7ZbChb90+Db1hmIV+7WabAiP9x8dPLx8oCzXpngqu35fqvaR58qmkg7
	 07RxxrlxY5xljEtCh/ARe1ePTKuRF42FYX8ps+ggUHRVSr7/K8Rwzh3wxh0zmx3KHO
	 WjJxF9Z6y+SAhev4ATQZW2iP9ubHvD6xq+1olerbNI6iVc7InZabAGUstK/XPxImay
	 E61/3jKFppUgg==
Message-ID: <sashiko-outbox-260730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/11] tty: make tty_lock() reference-less and
 private to the tty core
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <cover.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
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
Date: Thu, 10 Dec 2026 09:53:46 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 2-4 and 6-11: no issues found.
- Patch 1 ("tty: amiserial: do not start up a hung up port in se..."): 1
  potential issue (1 Medium)
- Patch 5 ("tty: amiserial: eliminate tty_lock()"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796890694.gi=
t.jirislaby@kernel.org
