Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218700;
	b=jtKM68ZUrDPBwZWhjv5cEPyn+rV2+k8fjWZTEttkzAU6HpQ8BjFYEY0vbnRk5gP+QIST
	 yAxSftWGreJqhdOT/7F8YPXwFpWms8c1XauGAlZ9mHR2mlsscywevdJwzhU4bBaWco1M4
	 NOe4tG1i6IdQpdZBWfaUQky6cweZCwJWb2KmbAKUP8xLMM0XOg1+CtJmQZ75qzAG3F9SF
	 qUE12bQm4VgIK5oD90TGsAHE56G3iAd6PcTpB9zpT2V7bsIEhkrCI3q2onc1z8wqS1jym
	 7pT/mQjAmVvfWN2v+Pfmp8kfS4vcuVX8O22KMDPxaZ4i6/qMDb2ZRozriAkVn+p7o1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vIBm/0f1YzlVAG/Hl7U+X8bd66AtDSNEsO5nBlYIcY8=;
	b=pMvxYzX6oG5C0hUTFSv1WaL/azoEjZR1zgbrVCxyGY2A9xiphtqRuXV74r1FkXQTcdbD
	 rs0F5FzHj59Y97KurlR/vj/4Ul7IR4uPu8gHUK+rQguM7GtH+nKhhWtyDCOtsn4hGxra/
	 mzX08jYntmm2IrvNZzsLWHcpGId760pPBzrJVoB5pQ/jG+T9f8cvzx0cCWqMcAVtzlqEv
	 IDq+RMP7oGQaihuuNHQKtlpqIoJRpS5p2P02sn6o7L4gZHmG8sZDhfP5+ma66PRAEd1BD
	 0iB4MWgXhMogWahOmi5ljONtb17++qRNfRaxCgwoARBwvt7q1P1IhdoK8cPG9G9Ecuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk5PjDbl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0BA606A31A
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 13:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk5PjDbl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435271F000C1;
	Wed,  2 Dec 2026 13:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218700;
	bh=vIBm/0f1YzlVAG/Hl7U+X8bd66AtDSNEsO5nBlYIcY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mk5PjDblDLFKVQ7ubIKhQB0LVU0sXG3ixlB/DvMFeBDgBoO2yGAg4uQuXphfavHzi
	 gO55ojlxKhVc7nvQq//vGrMi+PnRy8Rr8lFOdjtsbd+ZzRZKRtoSZoiYCneAKVwtd5
	 oN7/7XYHfzmcgwpYFtKFHaAz2iM+33M2CwjJJsc5rrnudEWz5KmMr4ALdo7XIpi/kG
	 1Fv9PyHSvhRvO4VnPrhBwkvrl5MnYjgLr0LHa7RgDG0vSLBjjCxUy7IoC+II4mCxif
	 9eB+y7kLUJghrKwCP0ta3nVTAR9ItftLYjMA6LFpYW8B4cB70AZoZ4KB2UM6fK+prO
	 wv3PBkwTZmv4A==
Message-ID: <sashiko-outbox-245889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm
 Seca SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yadu M G" <yadu.mg@oss.qualcomm.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
References: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:38:19 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

> Document QUP GENI UART controller on Qualcomm Seca SoC which is
> compatible with the SA8255P controller.
>=20
> On the Seca automotive (SecaAU) variant this controller is managed by
> firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
> by Linux on Seca use the qcom,seca- prefix.
>=20
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d41a6a0104cc10d450c=
23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com?part=3D1
