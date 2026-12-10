Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891818;
	b=bu426HQpmxHlPmgcaTOApccBhTVo76sNMxHRyaPlVeYg9WQhhhVJ2b0OsLOfbPkayNM2
	 g4sqMrndOIF+BLgu/MJC6OfI+wKbIs8423rt5JPP59tKF7rrOW2Yx5IDMJ6HllT7AA44T
	 vFEKHmRn0y5O7oZqBCzR7BTj+iGN+rxP8ynRhiaVYQSy27BbR8rx7Ph3refAPAE0iNvQP
	 fnP7SqiOOJbvb3T4R8JFy+TPX9VeCD5Dxovdo44vUfKrIeSoIgGu7FIPNwu89tEJfQjen
	 wgN+i3hBgtMjLgm8pWO9JZcXLnlu7Ry1zSdlCKsn6mLPO3ySwqmVpa08Z+XubkcADTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891818;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=bexueo80tUYJf7lm4oP5MGUsPtRlub2WiO9ARoJhO8tn5NAqa96eGX3wVFwJNhUv6yHD
	 acIrzHEbtgzv0lXIrWF2Wpin2/dfOOhj4sY7uL+HhA8SbIZXjmf5P3IhdYbX+R5duaYXm
	 yw8anDJJI+aUeFsU0sa2Xw8//RPkG9X1mjsP+yKmZaqXcmOSHdCXKqc48QtLMOmNj1KAx
	 EyO8qpqHGP4s+o+Q0O2BXzd+LwgUBUUAFi71Q9fcctZVTIa3kPc1RVxHAjivjVw3+bDCj
	 zaDBnZ2apAxJ+bL2FQGwzWyJAv9Wygc32dPRs7YjRJe3OGQcxOsEm3SsQOSCe8XRGuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=NQYeyUjU;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=EtpEDcx5;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E52E606A69E
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E52E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=NQYeyUjU;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=EtpEDcx5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796891817;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=NQYeyUjUPR3k+jrmYz8fMIjXNR/IEjfXgGfdlj4ViBDYNj63zsd0oQRVOnJIWNwt
	zzed4eoX83P7SwCAUlo5a92jRsr3AfMPVfSBhs3BAQM2go3wzVCbt/W8UcxQaPdX0Wb
	+tz9l491+4SGYXAhxLWw6OPV3jNB8j13dn6KdYx3vbRtz2PqKqE2WgomkVHprBUSss1
	PqiY1w4mhJb7CvHDHTrmKeqIBFndkkdZzZZ6EPYWyM/mpI0/mFFF/9sqXXinAODFsGS
	mYzM7b9G3fWov2TttDpq5RpFqiBPZBgMaCPvv2KRJmyxZBVnhe+Bld2EJIHYK5kbBfF
	u4uRoegsLA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796891817;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=EtpEDcx5d9HRBxaAwCjRBQgNroSeubGW80iQzkUqM0ILxed0NtcV/3cfvPG7T96/
	ZOPXQEQdrPiT/xJkv+aUKejcd6rV/LrYAyUJZoQrG/8gg88Gdns9jpWX0piGAMZkW/O
	vkoRzC3oEcIreH4GHx2j4ZLu86b5mwz1C+kiVZkQ=
From: Customer Care <care@chinamailservice.com>
To: linux-serial@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8C?=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f1934f1-9721b012-50ea-4fd2-b251-76ca2d1744a9-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:36:57 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8B
