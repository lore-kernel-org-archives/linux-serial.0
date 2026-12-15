Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321968;
	b=e9BdouvEBpgYB+SwbVhnAhp536A14C2chKcbMeyVai8Dm9n2CgsL0mevai0QweYwVEVd
	 vvRi1fz9O9xUhpTuq9W6NiVQnhuHr/Cl96tX5YvPQ/Fx/A59iVn5+LmblkqauTxiQAQhY
	 zdV0XRQs4/u4icG5nT8X8CzzLZtTlfkGqgpM1fZh98fEsfRiXL3Qh3VSmOcPdLnOwmmzU
	 plum/5r6TN5d5RrglZIHBRQZCBc15Tg6M1sZ3iAmERgL0+VnYohggrx46tz7iUuuWlmFH
	 J9qgNPt+mFpU/cCZ9FRGn+8BnXzASATfG2vnuIgq5CU8f83CsIuDuu9kUchYtEcZodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=22Ellz7Y4EULLmkVX3zmZ9zOZ437g/QtroNAg5/j3RA=;
	b=IOfbcGjhT43PwxMNS6AQwlH7a02V9e8liyMevHBCkN+2vRdlXS6GmgF5Lnuh60vpQNdz
	 lweGbj/71OD6gdU8tSvFHkIalconWNr6ETRhItuQAEU2SOlqrx2vUOUfmubo8RAlTnUF4
	 FDBX7GXZ3V/2Hv0XeN+2TdVD/pdF2hSTVki51AzMT06EGZJE5id6oEswooMwMMnk2dMr7
	 19siTPNCF3ZhpIuCDYan6/i7ew/jK9lIDqQg4sYiVJDXRVm/clj9h6wpVxVwULu79dEQj
	 cA/8YwFaq+IXb+7euuFkvURXBIIWaC1GB1eqQiMtRKRre0yYdO8aioOaOxAE6+U199g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsRBDnEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790D6606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsRBDnEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 712F71F00936;
	Tue, 15 Dec 2026 08:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321968;
	bh=22Ellz7Y4EULLmkVX3zmZ9zOZ437g/QtroNAg5/j3RA=;
	h=From:To:Cc:Subject:Date;
	b=XsRBDnEr6Cg71yBrKwyf9fGjjmDIJV9qovFfpq139910f+ry1Fpi5KOeDkzBa7bG4
	 +hWkwxLNidgBmy5I2gzOW5E8tRy0XBw5w57TGAK0ASCsB2N0KOkGHBYsk7NS7ya9j2
	 ToM0abhhZ2AJpoDEFk+yhBRVy3NrekqMO5GOYiFfGW0yDmMg+zlmh1wQ9dz5tQwKod
	 aQo/UZSKp4BP6EmdYWhg6So0u1LTIRZW0Oae8rvEWZdFz4LhHUFManUFBefd/TeANZ
	 n3jPaxFdv4TFnN17PCIq7c5fQf9icNu8/im+e2lXoDgJBlj7OvPxBCy2bBMFDap39W
	 cO/QfLHeUwOOg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Markus Probst <markus.probst@posteo.de>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org,
	William Hubbs <w.d.hubbs@gmail.com>
Subject: [PATCH v4 0/5] tty: make tty_lock() reference-less and private to the tty core
Date: Tue, 15 Dec 2026 09:05:59 +0100
Message-ID: <cover.1797321601.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tty_lock() has always done two things: it took tty::legacy_mutex and a
reference to the tty (tty_kref_get()). tty_unlock() dropped both. Most
of the users do not need the reference at all -- they operate on an
open file, already hold a reference, or run in a context that is
guaranteed to finish before the tty is freed. Taking and dropping the
reference is a pointless atomic operation for them, and it hides the
few places that really need it.

The first six patches of v3 (the amiserial and speakup fixes and
preparations, and tty_close()) were already merged into tty-next. This
is the rest of the series, rebased on top of tty-next.

This series:
* converts the kernel users of ttys (speakup, serdev) to a new helper,
  tty_kopen_finish(), instead of open-coding ->open() under the tty
  lock. This removes the last tty_lock() users outside the tty core,
* renames the reference-taking variants to tty_lock_ref() &
  co. and introduces tty_lock(), tty_lock_interruptible() and
  tty_unlock() without the reference, plus a tty_lock guard,
* converts all users that do not need the reference. The open paths,
  tty_release() (incl. tty_lock_slave()) and __tty_hangup() keep the
  reference. The commit messages explain why,
* unexports the _ref variants and moves all the tty lock helpers into
  the private drivers/tty/tty.h. Nothing tty-lock related remains in
  include/linux/tty.h.

There should be no functional change.

Testing:
* Each patch compile-tested with gcc and clang (W=1) on x86_64.
* serdev was not runtime tested.

[v4]
* the first six patches of v3 were merged into tty-next, so dropped here
* rebased on top of tty-next. The remaining patches did not apply,
  because ttyport_open() in serdev now holds serport->lock (commit
  bbe11d96b074 ("tty: serdev: Add mutex lock")). 1/5 is adapted to that
  context: the ->open/->close check is done before taking the lock, and
  the error path unwinds to err_flags_unlock. The rest is unchanged

[v3]
* check for a hung up port in amiserial's set_serial_info() right after
  taking the lock, before any port settings are modified, so that a
  failed request does not change them (Sashiko)

[v2]
* new patch -- amiserial: do not start up a hung up port in
  set_serial_info() (Sashiko)
* amiserial: hold port->mutex across the whole port teardown in
  rs_close() and rs_hangup(), so that set_serial_info() cannot reprogram
  or restart the UART in the middle of it. Protect port->tty by
  port->mutex too (Sashiko)

v1: https://lore.kernel.org/all/cover.1796810085.git.jirislaby@kernel.org/
v2: https://lore.kernel.org/all/cover.1796890694.git.jirislaby@kernel.org/
v3: https://lore.kernel.org/all/cover.1796975541.git.jirislaby@kernel.org/

LLM assistance was used to write parts of the code and the commit
messages (marked with Assisted-by). All of it was reviewed by me.

Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Markus Probst <markus.probst@posteo.de>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: speakup@linux-speakup.org
Cc: William Hubbs <w.d.hubbs@gmail.com>


Jiri Slaby (SUSE) (5):
  tty: introduce and use tty_kopen_finish()
  tty: rename tty_lock() & co. to tty_lock_ref() & co.
  tty: introduce tty_lock() & co. without a reference, add a guard
  tty: use tty_lock() where no reference is needed
  tty: make tty_lock_ref() & co. private, drop
    tty_lock_interruptible_ref()

 drivers/accessibility/speakup/spk_ttyio.c | 12 +---
 drivers/tty/pty.c                         |  4 +-
 drivers/tty/serdev/serdev-ttyport.c       | 19 ++---
 drivers/tty/tty.h                         | 26 +++++++
 drivers/tty/tty_io.c                      | 84 ++++++++++++++++-------
 drivers/tty/tty_mutex.c                   | 45 ++++++------
 include/linux/tty.h                       | 12 +---
 7 files changed, 118 insertions(+), 84 deletions(-)

-- 
2.56.1

