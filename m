Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811593;
	b=uZ681WYcKRWyL1SA2PQd0NpQWzknoI/+HdxTXXcOrWSzMk0U3PIU1Q7qBPkOWxcU6cqB
	 BpjwbZy5/JbVw+3+0CwGK3GCFhWI3Htqaqow3jc/QBasZ0ZtawBQ2m3nsn/7SOIeBHtnB
	 8GG7fZFxTBbADV3D76SAer2ZmVSVznbS5QXEYk9TMFEPVYExH3VdfC1mLDPJkDM70pbJ9
	 j5HGmZew9592fEEkufBqDdn8VRv7JTpVTJYttYlUiBbMBoIjFAzIoBrwTSXKm98M6Qwf9
	 6PI98FQPhi055EMPZD2WK9yfUwyn96gKI7dsfUimFw/FkF2os2Mj9pNzhJ8OVZIdO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1FoDl6U3MaTy02ZOS0sr4oxLhduaeWS3yf680MhCU9s=;
	b=wtOKJN74wFCud6uv+1WDrK7AhP27PemT88jlvIZZTlOcvYzuoE1leHhM1sm5xE371NCQ
	 QyqYpLFtges9T3m93qQMJiBjHK2OgiA+3DGZeSf9LRFd29vLzeqvlNcnzvGJUgg+BzeQc
	 fqzDKWnIk/r7yHH+lwy1mFv4ka0bRkTOqmYzl6C98o45pbfPrJBaLuZFeXwyj39Ef9uZI
	 4K0NEFoD3clfzYyWGY2h7QdiwT88fMtrn/IV+LuGr8fddhU4qRA7LB21l5QJnLZE5TiHY
	 M8C3mbL+OOa2MLcPxYYQtNXcIWzsCw1X+qobabzbuuy/ZZzdUE2Dryt62Rzd+wnIxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mS/nYaXH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A56606A334
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 10:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mS/nYaXH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7F3D1F00936;
	Wed,  9 Dec 2026 10:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811592;
	bh=1FoDl6U3MaTy02ZOS0sr4oxLhduaeWS3yf680MhCU9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mS/nYaXHezeix88MxOrkQUu4S0RgZeAH3qy0jpaDM80wW7s3yoyGtNkMMDafcrJcM
	 UW5VaYon9Y1XlzVUHIjhtXfaPWPfMGVKQtp6xXH0rrpjm3KHV/ePDoWx/uA2nQ7HcT
	 rTcX1b3ixN8FcoYZmA1USkTmSzyECobd7OmuurFhi25jMD9U8O1L7lIBuJ/BZYwDW3
	 qOFlLnM5SAKk9B7xdwFL1O2qKNQDzQwmKEUpGG4G5aval1hvsiek5Qm9anir83jtS2
	 naGe7aW1nszvWEtpkfR/opp9nViYHmvxSCyO6NEIB/QszVq7rK+mcu0IjO8q/UFyFe
	 7lxs5S+A0Gr9A==
Message-ID: <sashiko-outbox-258494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] tty: make tty_lock() reference-less and private
 to the tty core
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SmlyaSBTbGFieSAoU1VTRSk=?= <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <cover.1796810085.git.jirislaby@kernel.org>
References: <cover.1796810085.git.jirislaby@kernel.org>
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
Date: Wed, 09 Dec 2026 10:19:52 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-3 and 5-10: no issues found.
- Patch 4 ("tty: amiserial: eliminate tty_lock()"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796810085.gi=
t.jirislaby@kernel.org
