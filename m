Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403504;
	b=1jBbW8eH/JKOWU68lYacelTS+FuEh3ziKaajcbcKUE18+YsiTzEy05rrJrBu847gqQHx
	 5ob+ksfQqyVofxxv3enBu7pmTmU20o4hu+0tARYWKfR4vyhR430a4hSU7ZwaQ9+Ioai3c
	 pFM8GZK39PbOlkABrsph+bUjnvLad1ghNa7wXJwueVssznkEyBte0WJ2OZLYxc+2WHvNk
	 Fd1BB/VYjD0eXACGRM6Z2DvB+gIDvLqE0y7A+2WR7Z4yhCkHI4EqoVKZlgzsYOtNJ5jXk
	 CaQS3Vyh2KGiGYwRFWk5hnfGRLJdJo59G8bMQpozU5aTU1bMoxxBx8FsusUx1rPnsXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:
	 X-Developer-Signature:X-Developer-Key:Autocrypt:OpenPGP;
	bh=kxecdDp3PfhDpGpw8ngISk6m+/PxtFJkwfa3eZq2w8c=;
	b=O9bG8YVM05Zmw6s35KZFrjW8IJtj5UveR95Ru553a3Ypm4lE9h+8v/O0PegZRRPv0UIP
	 Hf6uEUC9TTCpxLeW4vLS138CRfr3+XAFS7dodG6JxjV3rY68qYKJETDdKOlhEbPInirDt
	 bBouQaerFC4tYynGeUUj9Ic4RQD/CK1auzaHFnRL/64zEdAzz4U6jb1pXxXexzJ5TdI3m
	 Aw9+CyNu/+/Gy6Ap5UOc1mshHItEoIXHRBga7hyZSgiCyJAkbWO1EeM6vmkMERn1SMFrf
	 15VtL4c3+CeUuYSBfutatuPoiSukYD1TRMerJoelBNJQe3bzTxqO/Ai1Nfimy50zDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=aVXnDD8s;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15491606A322
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 16:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15491606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=aVXnDD8s
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 74E43240101
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 17:58:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796403502;
	bh=kxecdDp3PfhDpGpw8ngISk6m+/PxtFJkwfa3eZq2w8c=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Autocrypt:OpenPGP:From;
	b=aVXnDD8sybPXWpdGpdRuyMWw1nTf0pHO2Kb1N0hwqSQWIzB/MkJEWaebOrD63ddCu
	 caauR/if4MB45ioAYIOnXbeweTbRYzcCIDhps0Y4Zi1J0DP46/X7by/Vlu4YSe10Vy
	 1tGcUtFWyZKPQOK6THUpdflal34Ttz1iOXk7IgMOXDV4qE1HWm7hm4LVarM1n9gdYa
	 hlgdQhYsCLk2NW+2qlR86H2hBPWJvXmvDqNE99cS+XKdddrG+GDnE9TaBUUCODj5Zc
	 rIBwzX3f5jusiEQfVF07N0YlOlLEwI+DADiE9rKJdiMEaFG7M03TOm45Kl5mtcZfvR
	 eQfO+4BU4jBoA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgyP64gnDz6v4T;
	Fri,  4 Dec 2026 17:58:18 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Subject: [PATCH RESEND v6 0/4] rust: serdev: Refactor
Date: Fri, 04 Dec 2026 16:58:20 +0000
Message-Id: <20261204-rust_serdev_probe_refactor-v6-0-0e12b6e6853b@posteo.de>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: Ayush Singh <ayush@beagleboard.org>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Jiri Slaby <jirislaby@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>
Cc: greybus-dev@lists.linaro.org, linux-serial@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 driver-core@lists.linux.dev, Markus Probst <markus.probst@posteo.de>, 
 Sashiko Bot <sashiko-bot@kernel.org>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3181;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=ZH/v6n8fGQnwHz3NY31dyu8fAX+5wtgcVbtiIrkx/mk=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrEvEpq7oia4yBPszo7abQLRnzTy8nyJbaZi9MR
 xaB7YXntR6JAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxLxKRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9L9JQ/7BA0J8wKV7Sf8apaVrnaS5dvqceeHGi1
 w8plm4Asa2Tzn0TQndxipu7YFPDP4sv118Am1JEiiac68Orkrcih5MhRIHEoavKZwhWvkLcSy1x
 wFe6ClujP9cLRw1hrjsEqBSVygHAzELUg3nTud7rgZqMxOdiYuw29CEG/Vw1YIA9VyfrbWG5aaf
 8lDKy0FG7XS7v4BsOFUdHs1dCUuWSBleUYxVuJIfz7dUx2H1//g9S4l3qaVTOp/R6Idcr3q14jq
 JNOvMyW7fwpWZtcfP6AAPta6vuaxMhdX3kx2hz7wwFpYWxQvtIm2IPJRzEW//68WyOSGeZmebSI
 VMNRKILUa3pXfGjZb6vk1QwM20ljhyW4fFq0knYS9ldcuDV0Ee5LVfNDNQ3mnihw3mms8HcOeN2
 6TP/PUnN75qt/RmnjMQK4SD+1HmBj2lZt9XdF1KYUdR8nZ+RUPaGR9rUzU/Msv1sgEVxHprNi6m
 7Cf60mVq6O6vseV6zcGIMEa/Ksp0OTr91Jn+Mh4KVet0I8L1asXazEQNUVDngtZLDl0FMVy0ZWk
 YJus4ZBzOHpexkjzgedm6JsyV8A3GISTnj8tiJ6ysdvNsXbnuZIQgTXUxAgfDnGQpv743d7QflF
 nFFsIOI6TDwXgq9fsnRufooVQfY4MKefDKD3kARk1PTcj7SlOWrw=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

The following has been changed:
- introduce mutex to C serdev tty port controller
- introduce a new C serdev API to fix race conditions and simplify rust
  code. Should also be useful on the C side.
- fix race conditions
- simplify rust code

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
Changes in v6:
- fix issues reported by Sashiko:
  - fix compile error on 3. patch
- rebase onto v7.4-rc2
- use dev_WARN instead of WARN_ON (WARN intentionally kept)
- Link to v5: https://patch.msgid.link/20261022-rust_serdev_probe_refactor-v5-0-a27d862a415a@posteo.de

Changes in v5:
- fix issues reported by Sashiko:
  - fix access to serport->tty outside of locked mutex
- only lock receive_lock in ttyport_open for set_bit
- Link to v4: https://patch.msgid.link/20261016-rust_serdev_probe_refactor-v4-0-46832e034757@posteo.de

Changes in v4:
- fix issues reported by Sashiko:
  - add receive_lock to prevent deadlocks
- Link to v3: https://patch.msgid.link/20260930-rust_serdev_probe_refactor-v3-0-d1b6e77135e0@posteo.de

Changes in v3:
- add mutex
- Link to v2: https://patch.msgid.link/20260920-rust_serdev_probe_refactor-v2-0-43b855162f5d@posteo.de

Changes in v2:
- fix missing memory barriers in serdev apis
- use `tty_buffer_restart_work` instead of `tty_flip_buffer_push`
- use `tty_buffer_flush_work` instead of exclusively locking the mutex
- add `#[inline]` to `PrivateData::driver_data`
- remove patches for mutable references
- Link to v1: https://patch.msgid.link/20260906-rust_serdev_probe_refactor-v1-0-69cdae0074ec@posteo.de

---
Markus Probst (4):
      tty: serdev: Add mutex lock
      tty: serdev: Export functions to pause receive_buf callback calls
      rust: serdev: Replace `active` mutex with receive pause
      rust: serdev: Simplify callbacks

 drivers/tty/serdev/core.c           |  56 +++++++++++-
 drivers/tty/serdev/serdev-ttyport.c |  80 +++++++++++++++--
 include/linux/serdev.h              |   8 +-
 rust/kernel/serdev.rs               | 167 ++++++++++++------------------------
 4 files changed, 186 insertions(+), 125 deletions(-)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20260905-rust_serdev_probe_refactor-0e2b044354a7
-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmr1964bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSTjcP/0JUJpxBfi4xWI8m2J9z
yBYBAgoD2ePHJ40IeQBlIOQhIrj7+Y86G6ex78GybRK3bobR+PGek7XlJtfbWY6t
ACkgiI7CXyB5XfEQdNFF9wXxDCPGCnBUc7UUT7LJFDCqtn4rLueMcvgOxvDnnUx0
KdiRX75Rc+BGo9+/3IqttFvzXfwCAq/B45o1jScq4owclH7lXzy7UpBhxq1tLcpv
evyGBhWzjHW5H35NnI5uqPhqMUAS0QcByYcNDJLSjDZcnMURnpGZ5K5evmJQXue9
SoIJsFhBopV+hnbqeu6dAdVrclrNTtFG71xp8sjsZrrWfUxLZ+Iv9BsliLJ8NnKr
SeYuHFZvUJv//uXmK9/x0bxEVOgeV09sWRjfTEfd7D3itjscZ1b0yKmtp+jjWyAO
/CYEq/g+6Dvy0NDYiYPxg3sbXcNFJNQNiH+SqQx7GgewQ96Uv8MfZgD3Klt/KRxu
cXL1EdM0ILrqUkiK5C3M2DLUpa+59e7QEZz1lkv50SxiYyLN12xG8d95Ax7y5NwK
IAd6o6+LvgEMmxz3euopeKeOPolNdn5+eZ+LdB+EEyhyvBBHQONgdMGVPdAnI6NK
4VsnkSgWY6gKxSsO53O/bWihMzC+kVYbBLJppC4JZwV2oqnSgJf8ufRtqIFXUioL
B8Ev8Cb3L0yZqBqfbymZ7Jrg
=SI2b
-----END PGP SIGNATURE-----
-- 
Markus Probst <markus.probst@posteo.de>

