Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533114;
	b=3YwcFh+f7oh+q6yaUC2iz5yvBdrf9/8kVS/vYn1yZrEnhFHwkFYIZMhFV8QF9wOnux7I
	 xQSicBj8mlQXfp5hrXVLd+o0/0eyuk9OyGSmBVO8V6jJt5Rg8XlySilFsslyDD2y+7tNR
	 wk62uureBUA74vObIig29Vhsvo/SUl+jsf0jMlFxWRPkFxnPj+dT3xo1igDGjxj6320dz
	 IPSHbALw8IGTmAwA4T5d1eQBATHhLOBv1898lqs6g/PJhWgpZ8m1pmDEJfpHobShnVKkT
	 HC/ZeN2mWM7N1k8UPGJfItApE/xKrQoCcU5Bo6eVy9kc2fM9ULRpLUwkNrTBWMFhU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vwOP9NRcC0AyzEnyWjiDfMUi16R4rxh0bFFlc3YvtUc=;
	b=nBkn4Rk/P1rjh3UBv01JvarEJp4lEJ7UosasSTu7RW8btK/CK1tLYj24dYGyKc0FWJo3
	 CmzFfhyAfWhQf685I6tuRuouitBLHmz3780Predu400dpoYbazQOmxh8euaG18N5PSeOy
	 45ykKirpFC7C2TqRadjvzH8Ms2PRuDIJ8BciYh47hC8XH4lb9N/Z35+7vtZupnSuHqfcM
	 nNJiVHz0Z63amzHGswLMCALdt8w+xVELOrl3smLwFQXwewL8cH0s/A8v9uCv5ncccF2sG
	 eT3rw2sPMRFxPrxNXuLrs34DbxP6ie4Lx2QOKviZNhCF/lcXGyIOrAlVH+yvdoHYbKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOx6eY2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6164F606A329
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOx6eY2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB94E1F000DA;
	Thu, 17 Dec 2026 18:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533114;
	bh=vwOP9NRcC0AyzEnyWjiDfMUi16R4rxh0bFFlc3YvtUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOx6eY2K39S2SEWvbRjzTwoHjQnYDj6W075EY42PuS9sl5wtDePAiGho3Ecct+Ucq
	 5XilChumPlGbmeCBsZABPEsYJth8qPRwR00R2cCTlOs1BI1JH4At3BwgB0LbRSJXTa
	 eDfNPMzTQ/BKvCGL+FErWBQeUzSeTatD5UOssaq3xhM0jA7T9BFl3++GG1jR9boj/S
	 LlMwJT36jSt7phS7E2NUU1bd06zbconezBOw52kAeUSvWJ2/UYiIHngigKsmyUmM+0
	 jsg13jBvHvPjJhH9FskDHaQ7unRgtUeV8hM1r60tlG1nQ2VLClpb3YIITmeYiym5Vm
	 DSSu/JdlnQb4Q==
Message-ID: <sashiko-outbox-275947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] serial: 8250: finish DMA and RS-485 shutdown
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
References: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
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
Date: Thu, 17 Dec 2026 18:45:13 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("serial: 8250: prevent DMA callbacks from restarting..."): 1
  potential issue (1 Medium)
- Patch 3 ("serial: 8250: serialize live RS-485 changes with tra..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-submit-ser=
ial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com
