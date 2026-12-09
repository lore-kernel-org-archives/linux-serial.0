Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831841;
	b=sAph4YMMTWJJTLgCjxS+gxMYQ0NsP+v62jQVuDoHH/R9HxaZe6VD0X03JDJtLvbIOQ8H
	 Zkt4F7jFusMmb+4ysX7tXCDPYmoimhRZfeh2B02PWAs///O1SPGU77BAG/VwNbqPBy81U
	 dQSd2PJKKQm7OgPDS2CAfEf01mXx17uwnmxiTdEa6mBFeQQ9YE4sgunX8UtPy5EyWopoh
	 FE5TPqMzXEC9hI166sbqe3p4wI2NAIkppTpHcW8Qznmq9UMEZDOLodgqVa6IygLH29FhK
	 8pNvP24w738hPqD6gaeu5vjYFOWsxAKAT+IHuxFj4M0JHVpeSUWFaDAxMWwhMSm+iXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UbmAcauMq+e6pOKkSQcFfLGIqZ4Lhwg3TpKWxKKvsE4=;
	b=TgLonOfkuaoam7kT/OHU8YVKyxmztBmvIfjbUn9T+bKHwz3dAr/6Vi3KktyT9CcWCqKm
	 lpHgIZ4cYO0D6Yjlql99cmg2jMIIcFkr2JBjsVRrP+H54x/TLsCVBwQf27JtALQsX46JF
	 1QAyxUtDXZNbZPb92z9+j9TNfZncG5lcLhtqIg2i5/7hYw0MOF3TW8DB2zDUYMLDDlxDm
	 Q5DJ+8K47RLqH86Y9EnE461fRJFcUUWFpO78c3CRaVCJW2kDBOwsSevpWDEvGNq+qbjbo
	 RXFsAJlMZdwevvOrsE3l4V75xOOXaIt3p1mOeVHBAiYd0ib+0G3v7trGCFFm4ZQWYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb3l5dKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C7A606A32D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 15:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pb3l5dKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C5D1F00936;
	Wed,  9 Dec 2026 15:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831841;
	bh=UbmAcauMq+e6pOKkSQcFfLGIqZ4Lhwg3TpKWxKKvsE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pb3l5dKUjRMe5tu6D8plEgRLsCeFo9GEZdcPPQ0fjdI35rmmiCNaHve5kzHFQj4DN
	 VPa51mw7ILxvXOfYlheoB1fu0DWEnKTT+b7R6m+7nIRz8MeiPZe3IGWqwJ8vYSa9Bd
	 yqcGLvw/gCVG3TaMTTpUTMAiwLvz9AlzVN1FfFhqQm8iU5/jvMMgYW6WyXFMNPaja6
	 TyWvKKeazofGDyuE8Dk4nwdsSSU/r89susXSDsd4ngTKQM3ONXweCT/J3dW0YjIHuw
	 9+RfPNN2NQCGiao9nWNrS/WAbkhJVWZv5jU9uUzcmRKzctRjWKge7ohqGk43agZx9j
	 7DOTerAUIu8Fg==
Message-ID: <sashiko-outbox-259110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] serial: max310x: simplify clock management with
 devm_clk_get_optional_enabled()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hugo Villeneuve" <hugo@hugovil.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209154715.237533-1-hugo@hugovil.com>
References: <20261209154715.237533-1-hugo@hugovil.com>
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
Date: Wed, 09 Dec 2026 15:57:21 +0000

> Use devm_clk_get_optional_enabled() helper instead of calling
> devm_clk_get_optional() and then clk_prepare_enable(). This simplifies
> cleanup code on probe failure or driver detach and allows to remove
> out_clk label and associated gotos.
>=20
> Reviewed-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
> Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154715.2375=
33-1-hugo@hugovil.com?part=3D1
