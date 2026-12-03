Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321601;
	b=asQkNkIwpxtxjTVzRRVx8IRpJCO276358vBikMvN5FPNV9cIvHj/R5+ziQiGlla08r3d
	 7d0FTT0PE0RK7FIvUFT4MgVr0q3zgpCF8Bllno/Ca02ukrFGUspnVryw8XfEVS8cY6rby
	 iOhn4C9bzoWqH7y2EGTJQnDL4lrnVwlaRHp8DRSyQwchkilfH6qqHvIQGDmxqSOhAHJjV
	 LdsCy668p+KVdeTtoxT0IjxvFOn056ChdYAR/Hz6Xxk/eUuALTu6L/P7uIBvPnmw92gCO
	 7nvVeYrB29bI4J0bv/394OIqdrhcqHIC+jocL1FxDq2KL/IFKj0SNEpLWM5HjC6Q6bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=exqsGR3RxZditrvlQCGZtscOMxqWSG86Bp//vWqytPs=;
	b=Wh49jGlhmi1RUR9JDTbxcL7/uXyfwnrsqr5Ne/0iM7q/plPJAqgegjdKapGNvRw1fnsk
	 Gm3d/HFa+eSwGsuVkjVQjjM9tig0XzxJQdmXkto/q5C0EajO/XtiNkRJua4Qo/XwGqmLE
	 75dRBvnE+ApMgwgsgBboK6t6aJ5t9Wg+9osTq2fFSKj3U28VPAnIKm3Gwho00x8z7k0BH
	 LiU2XKSQ+688q4fKV8B+3VEq14pUBJAtKU/JSa6wkwyAk4+R7j57b9tKvTTG43OboF/wx
	 w1iL2TNx3je1nOe02ZtQmFf1KxnBXxS3baE49r6c5B6IQbHoO51mhnfo4dAhBMbIM+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odU4zRar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E05E606A322
	for <linux-serial@vger.kernel.org>; Thu,  3 Dec 2026 18:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odU4zRar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA931F000C1;
	Thu,  3 Dec 2026 18:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321600;
	bh=exqsGR3RxZditrvlQCGZtscOMxqWSG86Bp//vWqytPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odU4zRaro6MgpPxb95tAzv9dY8fi8YDWMaXVRGe2oNUd+KAh5XbNN5mPRPNBbqiwa
	 NjWNBV7jQhU0SZDm5WmUqL44okZyVEn4d38QHgRyffvlmC4InkptoEHUsjsUhT1Rl3
	 yEkDyOx1RxIi5g1PrBG8+iP3VLEzbyI7fyioR6c+09Er+r/J9+YgT7MUgTZykI6CFO
	 v6uunjYPOBm0evUvpcfxh3h833LV2yGlPp0eF1bLqJ0TBiS0c37yRWkCXdMJl0hMRh
	 IP6I9tQcJjrWucDcaWCkVNa2nR3Bms2P8Kt4x1SL6CCTt/6OrUSGSbmByZ5dahAxkA
	 u7ynXn6A/n72Q==
Message-ID: <sashiko-outbox-248358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tty: sysrq: Fix missing SYSRQ_ENABLE_DUMP mask on 'q'
 and 'd' keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261203171729.442393-1-irogers@google.com>
References: <20261203171729.442393-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:13:20 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> Both sysrq_show_timers_op ('q', show-all-timers) and sysrq_showlocks_op
> ('d', show-all-locks) are diagnostic dump operations, just like 'l',
> 'p', 't', 'w', 'm', and 'z', which all set SYSRQ_ENABLE_DUMP (0x8).
>=20
> Because .enable_mask was omitted in sysrq_show_timers_op and
> sysrq_showlocks_op, it defaulted to 0. When /proc/sys/kernel/sysrq is
> configured with a bitmask (> 1) such as 0x8 (SYSRQ_ENABLE_DUMP),
> sysrq_on_mask(0) evaluates (sysrq_enabled & 0) =3D=3D 0, preventing 'q' a=
nd
> 'd' from working via SysRq key combinations unless all SysRq functions
> are unconditionally enabled (sysrq =3D=3D 1).
>=20
> Found with Clang's require_explicit_initialization attribute on
> struct sysrq_key_op.
>=20
> Fixes: 88ad0bf68905 ("[PATCH] Add SysRq-Q to print timer_list debug info")
> Fixes: de5097c2e73f ("[PATCH] mutex subsystem, more debugging code")
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203171729.4423=
93-1-irogers@google.com?part=3D1
