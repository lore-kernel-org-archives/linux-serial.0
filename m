Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810324;
	b=o/oUmSYydWvPzKJ/eMXOFXDZBgS4vWwnYnh8M7zTokcCR9ARJbjGJxJfBE54NyQlTYxG
	 QtZeWkpvQbplLUavDkO//Jl5n0ywNysstc6Y6P21jUbyq5zed4u9yOU50YOv8b1MSEhFS
	 Re0n4HC1+OEmVqj5JyJXae2DjJQtPCiT+htCZvO4+ON835sdp2lTPcgocz8FQYj8X4X3M
	 6ndZXaM4OaJHIzx7WPy/zePC0n5E0x0WdRo94Q6PuqlZZ3KdVnKlvp4SBgXO3AaHzAnpP
	 6JLxXcFVXiIbYi2W0MGbLliDSs/RBIGIHLrOFUmVfTWFZIA7ewV7VN+jxNJZYa/JL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fMHCZ6Xq/+1x9kw8XSBwOPP+BQhLWbHxec4SMMR6HBQ=;
	b=W1FnkuPBIU6Cqka+4PQRhykx2aNdt9cehNbWlnIfaKYkRZdbEoXxPJTf77nchprQsI3Z
	 u4u7Y14eUhCJVbYzY2HTthlmhpSOkiWO65LVmmrB4Anqk2XiWbARplgufqOvecwAgbmkR
	 NbZSNkdaadgdgZRMtBerOMAgBwVMTtS3CA/1hH2s8g7m5baFb94whJK/dDSBT3P04X+rS
	 KUm1Lp5g73lr2Q2s+o6R3A96BYx3uM71T0t+H1JXW7rm5fgPzRKma9Ye8rLh97WAbmNvs
	 VsEMMpv0NugN6dXyoSEqfpcNQS4FSW7wy2u2zG9D+yRemUSjPUt5cXgjQKdnm9R23uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeuSgOuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED72606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeuSgOuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84CC1F0092B;
	Wed,  9 Dec 2026 09:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810323;
	bh=fMHCZ6Xq/+1x9kw8XSBwOPP+BQhLWbHxec4SMMR6HBQ=;
	h=From:To:Cc:Subject:Date;
	b=CeuSgOucHbVnAukJYQC7f399hBD3ZL+OP/IIE+HesFWwHuIxRLkkK53aYPrKuu3uY
	 3tYHmcSBcxU5V7q0XvkI4o1l0Drxb4IUEZ+qlIu0o/oo0mdklzNCPdbRqje0+hJaJd
	 1jHTUCV4F9zEti5KdrCV9XVjm1aTyoUt6fE9vZRWGs+UQrS7xolxuR2jg7ZfkDOUET
	 34+LPHdmTXUQ2NOl9TJrPqKqkfFzthlzNCGHWr1aX9cFcGsFEOiF7tbKi863sL+eVa
	 4zSP3LtZeWySEO81yqHFV7r0NYUUDEQTaURsFBA8glTZSeQ2bvGRy8Es8sjMYwY1MM
	 c3c8x84FuzZ7Q==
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
Subject: [PATCH 00/10] tty: make tty_lock() reference-less and private to the tty core
Date: Wed,  9 Dec 2026 10:58:29 +0100
Message-ID: <cover.1796810085.git.jirislaby@kernel.org>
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

This series:
* removes the remaining driver users of tty_lock(): amiserial switches
  to tty_port::mutex, and the kernel users of ttys (speakup, serdev) now
  use two new helpers, tty_kopen_finish() and tty_close(), instead of
  open-coding ->open()/->close() under the tty lock,
* renames the reference-taking variants to tty_lock_ref() &
  co. and introduces tty_lock(), tty_lock_interruptible() and
  tty_unlock() without the reference, plus a tty_lock guard,
* converts all users that do not need the reference. The open paths,
  tty_release() (incl. tty_lock_slave()) and __tty_hangup() keep the
  reference. The commit messages explain why,
* unexports the _ref variants and moves all the tty lock helpers into
  the private drivers/tty/tty.h. Nothing tty-lock related remains in
  include/linux/tty.h.

Patch 1 is a standalone fix (Cc: stable): speakup leaked the tty and
left the port marked as kopened when ->open() failed, so every later
open returned -EBUSY.

Patch 2 drops unneeded includes from tty_mutex.c.

Patch 3 is a speakup cleanup in preparation for tty_close().

There should be no functional change apart from patch 1 and the
amiserial locking change in patch 4.

Testing:
* Each patch compile-tested with gcc and clang (W=1) on x86_64, plus
  m68k for amiserial.
* <runtime test results: pty open/close, /dev/tty, TIOCSCTTY, vhangup,
  TIOCSETD, fasync stress and speakup synth switching in a KASAN +
  lockdep + kmemleak + debugobjects VM -- fill in>
* amiserial and serdev were not runtime tested.

LLM assistance was used to write parts of the code and the commit
messages (marked with Assisted-by). All of it was reviewed by me.

Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Markus Probst <markus.probst@posteo.de>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: speakup@linux-speakup.org
Cc: William Hubbs <w.d.hubbs@gmail.com>

Jiri Slaby (SUSE) (10):
  tty: speakup: release the tty if opening it fails
  tty: tty_mutex: drop unneeded includes
  tty: speakup: do not call tty_ldisc_flush() in spk_ttyio_release()
  tty: amiserial: eliminate tty_lock()
  tty: introduce and use tty_close()
  tty: introduce and use tty_kopen_finish()
  tty: rename tty_lock() & co. to tty_lock_ref() & co.
  tty: introduce tty_lock() & co. without a reference, add a guard
  tty: use tty_lock() where no reference is needed
  tty: make tty_lock_ref() & co. private, drop
    tty_lock_interruptible_ref()

 drivers/accessibility/speakup/spk_ttyio.c | 25 +-----
 drivers/tty/amiserial.c                   | 44 +++++------
 drivers/tty/pty.c                         |  4 +-
 drivers/tty/serdev/serdev-ttyport.c       | 24 ++----
 drivers/tty/tty.h                         | 26 ++++++
 drivers/tty/tty_io.c                      | 96 +++++++++++++++++------
 drivers/tty/tty_mutex.c                   | 48 ++++++------
 include/linux/tty.h                       | 15 ++--
 8 files changed, 161 insertions(+), 121 deletions(-)

-- 
2.56.1

