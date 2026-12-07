Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686812;
	b=aqg6elDirJK2kIFf1YH5aCU5H+Wp9D+JBI8GSHZO8AtCbbm/vdTcZgFGukXJ6bzwFki3
	 WGH+Rmv6AEfjwKxP/7IZDjXV+O+spNlU0tPlVblkn4dIwmeyeDDu8BGzdXCdwEE8zM4OP
	 96K32jqjBFve2cELrAozmeD/aOKe8jO32g73Vvsi9zOrRKLE221r8jQfEr5hgCKvddbTZ
	 /nTYvUW1FRrEqQkuTfuXCHlZu7mfVHuDd6P29ZgU9kW4tL3ju/CiplOf12eTw+RYLgZzv
	 MkuREAFnr5JNSVtB+CGyj5wDihB3Vzh8/0eH3lJMgsmZaKpMcpRenRstJBdHC33YBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WiJ9qExV2oTWB8hm8tA7ig4tWG8oUcradF6h6fgTzb4=;
	b=HbzEAm+LhrQrTvQxOf6Nqo0L3UHm22Bt1BD7uBr9uWFLbcriSIZTDwv8hMmZzzuXuK+a
	 LduU4V/ql7Xvf8VfbXgVcoZumOagu3Z2kmiEAFvGScHOHVbxME8Mpk7/3dO84nGOGN/QS
	 WclOZbwHvBWyemSzy4raR0/Em8uKtEvFykK36+lst3HowGFkHLB3sN5f3V+5WljN2nxPt
	 oB2JxzVkru2Xewyuasa/3Cut1qARvuXm/w9Qm3bE2qTDoQaKrGMARxOu3LSm36LImen1V
	 Aziv1Zu8HaElmyVR06N0zNXlGf7CKna40vxYFjpiAvnfBXoH+Ghqp7dWBfGRbJVLoqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7C6j5Fr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DCF606A339
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 23:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7C6j5Fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA5E1F00936;
	Mon,  7 Dec 2026 23:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686812;
	bh=WiJ9qExV2oTWB8hm8tA7ig4tWG8oUcradF6h6fgTzb4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g7C6j5FrSLAikWLKa2EISFfYpsvEwYlnJvYIHrcaiDI3lTKAz1lkyr+1wvKCBQW/S
	 QuhycWiq5nCysPzZp92olH8Z0ieYVj8NrFh7AMFVmNQ8+UTYPol0mv9oDSeEaiagsS
	 uQSk4hD36QSzbt4fIcs5gc1jeWwmG3tIWtUq5MrFpIt+RhMkQiUZ4e1BTe9+v0TBxi
	 +yjfA6U76BC/oUrtZQOhMhmdeBJr59lJP5YYOcE67FjfIou0vkUal6VUnjdB+4oaLo
	 4jyq0HCYksKO87EV2ByeuOuPeTNDbgZS0hQLkmj6CUY00I+uimDqjEcsKdJUD7Qxtz
	 /x42lKPxfRLMg==
Message-ID: <sashiko-outbox-255403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 0/8] serial: 8250: serialize DMA cancellation with
 buffer reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
References: <20261207-submit-serial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:40:11 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 4, 6, and 7: no issues found.
- Patch 2 ("serial: serialize asynchronous write wakeups with th..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("serial: 8250_omap: serialize RX DMA completion and f..."): 1
  potential issue (1 Medium)
- Patch 5 ("serial: core: allow drivers to reserve flushed trans..."): 1
  potential issue (1 Medium)
- Patch 8 ("serial: 8250: retain DMA resources when termination..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-submit-ser=
ial-8250-dma-cancel-v1-v15-0-89aa2d4c614c@gmail.com
