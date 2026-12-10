Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890848;
	b=s+kBuwTknyEterEBWqp4+QzaVSpGEDE0gV1z4qNJVNiRqxHwjFj4gjtzYOLPBjUyXPxF
	 smxDn/asZH+TY5H54oNfS7nGe3rd9jRZNA5u55enlnQTw/LtvxxiQbPeCMttfH7jlJKru
	 i6HVVeyhjUQ3VeephZgBoJhKdyoiJQLDHgl3ydVL6G4+8wbhn8xyvrmq4QWMYD1wCSyC5
	 oB6GZK7Cc1ARywy5DGs9Duhaq0D8RCGNtROWot1pqdJBgueMmnEXXfiHH6i5ZnEv9sjaN
	 YbxdLHkrYBZ26zxTDBJaZjT/WfeK4Ta2VpFT6tNyOqyd3XsNVoglRkhHeN4SU75LBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0w6Lz17wAhPlefziwnMTBPXeaefrkOP0G+3jzMUnXAI=;
	b=LIqFF5rHQKMlvlm/q9BwsR/+aVL4ibT3bFjkCFACYL1Tm5uUwwFKGq3EjTepTrpwGcgm
	 fyusA2TThKbRXa8VQpTLi4k8eWJV9rDuu4yFas96xl7AmXh0zsdkXldDhAV6DNQYrZ4MA
	 hF3cx3cGGBCV/rLEtsyKMK3Sbi1RT8Usw9mdhTs0O04vD2P9QLkhMtEl8z81fk99aGg9I
	 HKjMzQva43ZlGr7hmrj9vO9zSBt2KynD9fXtE04NUVvU8J3HCCc3RzNwxNCdP/UBkWP3A
	 zbWN7ziVIHxFtGZV7FSaSy0L/bjlnmq2E7oZQbTd5KiJF4B6RRG8XarJnqOH/K7zv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h71nuYpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D25606A31D
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h71nuYpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EF3E1F0092B;
	Thu, 10 Dec 2026 08:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890848;
	bh=0w6Lz17wAhPlefziwnMTBPXeaefrkOP0G+3jzMUnXAI=;
	h=From:To:Cc:Subject:Date;
	b=h71nuYpPCYSoHF86f3kq5rE16zbb+n6uPXAv9vb0XuiFyUXOdrB1dOt1zQ5Njvx1s
	 JoRoypg8hXkeOSq0tpFE3+95jtkZ6kBjqzBxLzsCHEWYJ5an9i+Jk7PNPvsSLarSk1
	 n27WHw7T3H7bj9ClAXP0sw0WzJ6IDqxNA4xkkT1xNNnJ2PWoMPHchvoifyQ0m0j4LI
	 Xlm9eXKT1sh97Gz7v39ahKqNCSK2jRjVvz8NAr5erKKYzBOLSsAdOTU17KBgWq7BMN
	 KNwG06bL49EH3T5ZXENgv+vAmo7knH0vGBr5E9lFficj/M8LSoVOmS1fTQa5c3sjcJ
	 F4orieGodZ5gw==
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
Subject: [PATCH v2 00/11] tty: make tty_lock() reference-less and private to the tty core
Date: Thu, 10 Dec 2026 09:20:33 +0100
Message-ID: <cover.1796890694.git.jirislaby@kernel.org>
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

Patches 1 and 2 are standalone fixes (Cc: stable):
* amiserial: set_serial_info() could start up a port which was hung up
  meanwhile, leaving it initialized with port->tty == NULL (new in v2),
* speakup leaked the tty and left the port marked as kopened when
  ->open() failed, so every later open returned -EBUSY.

Patch 3 drops unneeded includes from tty_mutex.c.

Patch 4 is a speakup cleanup in preparation for tty_close().

There should be no functional change apart from patches 1 and 2 and the
amiserial locking change in patch 5.

Testing:
* Each patch compile-tested with gcc and clang (W=1) on x86_64, plus
  m68k for amiserial.
* <runtime test results: pty open/close, /dev/tty, TIOCSCTTY, vhangup,
  TIOCSETD, fasync stress and speakup synth switching in a KASAN +
  lockdep + kmemleak + debugobjects VM -- fill in>
* amiserial and serdev were not runtime tested.

[v2]
* 1/11: new patch -- do not start up a hung up port in
  set_serial_info() (Sashiko)
* 5/11: hold port->mutex across the whole port teardown in rs_close()
  and rs_hangup(), so that set_serial_info() cannot reprogram or restart
  the UART in the middle of it. Protect port->tty by port->mutex too
  (Sashiko)
* the rest is unchanged

v1: https://lore.kernel.org/all/cover.1796810085.git.jirislaby@kernel.org/

LLM assistance was used to write parts of the code and the commit
messages (marked with Assisted-by). All of it was reviewed by me.

Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Markus Probst <markus.probst@posteo.de>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: speakup@linux-speakup.org
Cc: William Hubbs <w.d.hubbs@gmail.com>


Jiri Slaby (SUSE) (11):
  tty: amiserial: do not start up a hung up port in set_serial_info()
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

 drivers/accessibility/speakup/spk_ttyio.c |  25 +-----
 drivers/tty/amiserial.c                   | 101 +++++++++++-----------
 drivers/tty/pty.c                         |   4 +-
 drivers/tty/serdev/serdev-ttyport.c       |  24 ++---
 drivers/tty/tty.h                         |  26 ++++++
 drivers/tty/tty_io.c                      |  96 +++++++++++++++-----
 drivers/tty/tty_mutex.c                   |  48 +++++-----
 include/linux/tty.h                       |  15 ++--
 8 files changed, 193 insertions(+), 146 deletions(-)

-- 
2.56.1

