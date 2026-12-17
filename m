Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493534;
	b=2s3fO7UckhUJV44q1ld2r7gSzGoPvz2drl76jYz3xg5NiVWAwOZgJVHf5ENTBxAFmHzg
	 lbHfiNGH7dWZmZGFebiGZ+qh9cFLLNhxSOOyv91DyivuBR4GDPTBEkscDJiqYuPNNdwW5
	 2oeo/uqku6CMLd63bWzRcXxbgQ+yAOBuoTENL/M6Gafxnzs/I1IwoubEY3CsfYKFI/Us2
	 0b5tdJwCk84ezZxrK/d7u3pZhogloK73F2CrC6e8qVuuNsD9jUQfpcGEESU6XN9sIaHZg
	 tH53m+VpsjtcfL4XpMiS1PAO0BBX7HVi+9kOioQz8/zKMIjygbbH8P3UdIg9ImIdUDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2EyJdVbtEgl080tkANEVnxRgVSC5coRK2MzXq0QM1NM=;
	b=FmPC9P1dfoyPUF4kZQHxMZgEe6o+UDXOY5H5rtse/Qd08pkXNRQt17P5j1xiLqh9Dt51
	 yxfNq7J/+ZkQKTDkhWQy164Pf5UT0Y8VjDavpYcDe92jbNVPhLRJAIjNRukOqRpDraFrT
	 iRa9cnQOQFHb/j7vHQMyE2m+rwgEeWHxiOD8GLx264ZnLQiNdhXmXljPi/q76cZMk1i5E
	 d/GnhIXdKh+wCbgF4Ld2MmvxTp07OD6TmabUWXESEXeHCTIIF26DoIOPuS+PyBGZC5cCe
	 +YjUruqzvp9em48Rk6VdvjSMkn/Y4ak5THoDJKWpjCUXtBK8TS1sLmcMAZZNypy1bUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcSzfTT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288C8606A6A0
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 07:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcSzfTT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9311F00936;
	Thu, 17 Dec 2026 07:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493533;
	bh=2EyJdVbtEgl080tkANEVnxRgVSC5coRK2MzXq0QM1NM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BcSzfTT6mS/JVR4cMZSJegEB7MybBv3s33EswFBMFGoE/jXPkJoPnj5Hn92+7uNKB
	 6vIfaY2WSK11Ck+8Z2HpX/0adtp345xX1r3bXbAIh8f5L14pPzLKnIqYAJL+qmRJqx
	 q7RUjxvQm5oQhjszsPkDnngYSm1LOG9StDC2VO/wXm3JIKyYJNoiD6e10bxHn4SC0l
	 vbc/7p3VjlLavKQZCsvEy6jfdQux++2Mj9ddS89AnRodKrhOOdf1nZ0TiIfOHs3/Xm
	 8pCBo0Kq7vje41F7SKL/Z9fghA1jlbTSP2I7suxIf7i496ZlGL7tPMENZ2f/zKq2yX
	 OaQEhTpKOnZoA==
Message-ID: <sashiko-outbox-274724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] docs: kgdb: Recommend a dedicated port with
 nokgdbroundup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xionggui Chen" <evers_chen@163.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
References: <20261217073956.16265-1-evers_chen@163.com>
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
Date: Thu, 17 Dec 2026 07:45:33 +0000

> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
>=20
> The kgdboc documentation describes how to share a serial port with
> the system console. With nokgdbroundup, other CPUs keep running and
> can service receive interrupts on that port while kgdboc polls it.
>=20
> On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
> eight boots when the UART interrupt and KGDB ran on different CPUs
> with roundup disabled. All eight attempts with roundup enabled
> succeeded.
>=20
> Recommend a dedicated serial port next to the description of console
> sharing so users can take this into account when configuring kgdboc.
>=20
> Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.c=
om
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217073956.1626=
5-1-evers_chen@163.com?part=3D1
