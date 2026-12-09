Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809562;
	b=In74DVwz2fQMv5xkAPNREZqOo8NflaQXvQpGHdNo1Kf2qJY2jEpzIE5Q9rD8b/rjpi2U
	 0k+UCmQLMxXoyDlcb7LgYr+evq+lC2WkQ4rnZcEX/xaSRnF+dw03PR1tsePUf8D14AcM3
	 7UB3+bZYFVUbTUvKG14yXkKC1B1V7BxN/k9B8J9G77uDmuItIThjVFR9q+1ZpoeqR/YGT
	 GXmqCsNhgKCUQcTug1RJzbnGGUp68qzTfii/soFgyO6IgMv4NeAAWwxOR+tqr32xmCdBA
	 qBlKi6UYf/DKOzg6FOCBsH99a0CZnACffehnFtF5ZR5ll6rNfHJNe85SjU/N+TmiWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809562;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=pCBGw8mcu0KNVd0vSiUNaPqQ0Q6Jh0B0gVX1qAyaQ25MH2PvLwtnSeW3xPfQEFHeqfty
	 UCbWFfAHhlM1qD/SQ+15f9AFzJUMQL2i6zA8IXNL9yWvKDIZrgXx4PS8cp2tlB3qpVukt
	 eim0V7O5247NrrEV1WFE1k5smZVwysPtjkNfO92+K0WeLzxuJYWiLhqRFJdAAg9sbcb4e
	 OwIhIL1dJQ4/tVESnApZ8tH3La//AW/LgazesFc9SJ2oTvGpZNYOUnco+8s3ckJbnvSPW
	 FV/hO80jiCbqTIBLCbzVKRdod59Gh6fx5tIJ/iI8sbYkoR9dgMsfHSc6MD/EGO8MF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Q70FoXAv;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF34606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Q70FoXAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809561;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=Q70FoXAvdOyx9oAppYVofSnvd7LulxGxavJkR7832hIWxaPlAPfjVdc5oyLShjaw
	aV2lrpWUHqswkUcYgAuWdC7DU08iXvcDEOqgQMdgztksxU2w31lKeKfe+MY8ZiyZAxP
	omWOObSsKdrW/EO/1MywwcUxFz5wEi1i20ZEsah8=
From: Customer Billing <support@mslogicmx.net>
To: linux-serial@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8D?=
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
Message-ID: <010001a25a32148f-ea8a7d50-b2f8-4066-8531-c29d54c9e765-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:46:01 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
