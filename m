Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672519;
	b=y4kbv1boVHY5cpGHqDWpASxB8E0Z1y4uJcklc9nrZRtk6hCgLyHkdfi0faxRIwfUQWus
	 t4sodwiKYdWA3tYJg5lacKAUPhDmXEiwWxW3XO6KUK0u9atWWoRJVh6Ua4OahJ/9JaG1t
	 wGHOuHpBIEkhVCdbIsd4E55dXKwRPypxhi7iV70MrUDyQqQuFHrwJ6OyTdVxI3LiOdQyS
	 0OVF0NNH7wvSm7KsizKI1a340fC5v13vOR190xUBRDkQ/rg0T5ejfc9mf0QxV+2cCOc4x
	 qUvvoH2uS75DubK92rLvmNNrkxxgcQFr73uaL02DpVXuQtssCQDROKVskr4I6DquVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EjF9ZHT5xXW7ypK3gQsFuZXStXajPkKBIoroIXAes4w=;
	b=ncf7SeTncOEM1Aka5YzPyCsojhXthWR2PO7Y5svzgRkHYMDkMHTcP/4FRWvIrIyvqZ5r
	 ndD9hQSt+3kY1BnRM/b2kGDyBqdN4i1rSv1MfPPeZRQuSX8W4egEvaakARekYuo33rV0s
	 f3ACl1xhr4RRCP6dvMcG0cU64K8GYli+W4NFirrvr7r6dJSapr/A0GKfUHy8kueq/Rv59
	 OuWVOLbCRM1Zv6eJNBrt5zLngOdKbtrzDhIxziIQwQagCYUbv+V2HuUw4j8VvACOjonex
	 66a6BhyDUJf7DUXktq6rlTUKAe/qEYPr/sW8J9ap4cWP8eYEiet0owLcsuMdTaEaYbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UZveoU/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279C2606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 19:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZveoU/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D461F00A11;
	Mon,  7 Dec 2026 19:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672518;
	bh=EjF9ZHT5xXW7ypK3gQsFuZXStXajPkKBIoroIXAes4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZveoU/AVwhEwNI0DrEQj/MctPGBDG7xzUiMWrEMz3vyZOCnO/vw6Qg0JksPkyMuy
	 gYDmfR7j8btZrqPGvwzQpcuXHJb2mgY3wJidHkGva8Zh4sC+qFI0p7WlSHLF5ZmrKn
	 0Z0ILS0Fv1QzZRYr8AUK3Yewmkamm+968FTRc/ye2N6iuw3siN0chc8NFrBsEQBADd
	 VSya4gEoJPoSwQOohXVLQ5P4CLWvvD3nKnag8eEvG8tAG1W1AcpAfN594n7kh8brHO
	 QDMcXpwQ94S7SjX9dpMhOKE+eHRW4TLekRqOiCMfSY5LwHNXSoawhWYKVXfHtfdggM
	 btv0pxrgYuHdA==
Message-ID: <sashiko-outbox-254919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] serial: tegra: fix DMA descriptor use-after-free
 and stale completions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Austin Schlegel" <schlegelas@outlook.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-serial-tegra-dma-uaf-v4-0-4fdb99d96117@outlook.com>
References: <20261207-serial-tegra-dma-uaf-v4-0-4fdb99d96117@outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:41:55 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("serial: tegra: ignore stale DMA completion callbacks"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-serial-teg=
ra-dma-uaf-v4-0-4fdb99d96117@outlook.com
