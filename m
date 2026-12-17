Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502254;
	b=Nsv9yiZxPvqUamBzyAStS4ls68A/0zjU4xpD3OAIDXaGonknkId8fHhCzwtQig1zGZBp
	 AHL4unAUyBYQT5+fMVYsOuP9Q7vL5ONXkSKgZvrdhOjJLIRpRqSdYTYWqydspZuEE3aYr
	 k/TVh8e/0GAm0L2dhqQ3fFHZjK0OYfWUcxDrbwQPr6qOvO70De50Dxu2nck86EJZGIIze
	 1/LkDWeO54Sf+LVQo4cJpwTgVJILBwwTbd5HO55nA/aE395GLcu97YtzO+ib/8X7fC1lX
	 MsoPnz3cNMZ0fW8KmfK1gvzpPYIqwE5xorEfwGMY+qWMvt74Ebm44kLGNw3aSYuljLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ht4hZi7d0UJJgHCCY2E9RKji8hJgcxhSHgsF3nPYS4o=;
	b=J4/Ih9Ei1Xt2XqARDnf1GcMEe/rQQmm41zchzs/3cuVz/82Hx0Bi/YEUi6acq4/ZZ3Lz
	 z6G0pQV9jDIq0Mdk7VdiJMNp/aYuS4LQcP2HUNguD87qcoUa/iSeQvOV+lJw79ZxBpg+z
	 48TEZNE20a+9uy7Gjwc3RzI1dEzugxTyfdcSqmHic/tGlv5D6s6tN8Q5PKVb/2t17O2EU
	 J2FXgwNeJCVJkAklIrX8wWLyCdrICra9Q7Letge4EDxTCSvwG550hvK28WXXt6MXoqlA8
	 RCLSpFFnyFfehzxTdl5oA3D+HuW98TcUqeyYGI9IU+rbg9W/z3sE6+VdgyM5xeSey9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsan+gOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E5C606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsan+gOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B39E1F01566;
	Thu, 17 Dec 2026 10:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502254;
	bh=Ht4hZi7d0UJJgHCCY2E9RKji8hJgcxhSHgsF3nPYS4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hsan+gOwpndM3wKNcC8wufBaGzNTIp5svIHpVsjCyy9qxle7yKgh2NavBd7c0LMH1
	 thuJSX5KzS72g4xFVk5rcXkKPbslC3AZD43aUCWX5vvyvFxFqgwc5Sp+pCGMSXDjYe
	 DVucQsHdS4enHx3qja79ecbhQWQHzQ8bIpm9q3WKJ21OhrPrXy7bRc6+TrOD2Wmv+M
	 jep34sxGum+6AyWGRax9Cpcqx+ZqKG+HsKQzbR2TJGTWGvuUIHvGXjVi/Jy1wkQtDA
	 vJnmaABxv6SiamsqZFIaHHplcPo6RtDEZPSOIba5H0XDxwbnN2VOozo7jGdV7l1L8r
	 3PQyFve9Y2xMA==
Message-ID: <sashiko-outbox-274957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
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
Date: Thu, 17 Dec 2026 10:10:53 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100130.2445=
917-1-angelo.compagnucci@gmail.com
