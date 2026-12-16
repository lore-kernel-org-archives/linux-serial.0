Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409644;
	b=w5/My/aHu79ljMr25akZ49qIgeG4W9I63KIEAks8bdX/KwNkFqT+VG4O3tb8d5XLsSqt
	 u5pPTpq7RAy+nnz76WwyFiFBZmGNFoAn51+xMfoPwyhT6fWH2WHdONwMdIXhfQwnBhgoK
	 6j5xL3SY+Lj03kVDfwvKpn3rUPUBdxEctEYebmb+VVuIML4Y/yZRs7oAY0Fh0kCvwn2Bo
	 G+5YXQxQgmYo3B8gaoDIkkNk2MW3xRZjwQSlHkGzdUElsCkMxDgxtyhSzXdu6pvYxnlSL
	 AUkFQCldxehLSvXCsLGMZn3Kw1KZHDwBWKUcYgOCvbRqrh9njwZCZYI0iO2e1YLSu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cixtosMd07f5+3DY2ggTg0hYnlM1Kv0EZ9KhhOfDIqc=;
	b=EXyavoxHY2eBvG9KifeoVKLD36EDP2nLKmOXKZISRyE6Iw32Rg1Q5hMpp/kJFpaeWKL4
	 OsQiF6fk5ABJsnSRyLb3+MBYCdmIaaQ33vKKRgtGcVMQRF/CM8chwdvPGnJbbOenhv7XQ
	 BgKmas7Vh9rgfqkjMmr8EFIXeRkiwa6fNYwpBJ8RgY4bxxq7nGGuD7x/dEN1RZDQA8Wjt
	 qWagE4wZLRwZQxgkPFTBwcvux1xLDKqjPzCIm3WH2Zh0bGvZKxUt2p14a7as9IgDglDgN
	 QSWLOblg1jt1ol6seh2ioGNpwb/AvADt+lP9ebV+kCfeCo+1ubj6NB14WVEk3GIjs7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwgkRoR5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92703606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwgkRoR5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BD3E1F00936;
	Wed, 16 Dec 2026 08:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409644;
	bh=cixtosMd07f5+3DY2ggTg0hYnlM1Kv0EZ9KhhOfDIqc=;
	h=From:To:Cc:Subject:Date;
	b=jwgkRoR5KTEr5BIxYyKfM77CaD3ks9UNkbRKU591DfvjU6Mc3PAc6Of1U2A0WjH2L
	 xpIaozmojcdo6sI/kklv25gE98Om1E9qTufRy2rlGwFUs57MfhqANwbUP3Xj+t/DKI
	 mEDixBqKH9lBeERHyYu/GTA8ZtFkCr4lbCT9PPI2V2GvCJfC0pno8MUackvwqVXmLu
	 CB5Iz9jwWdaHilXYF7FByOBPxEr/PtImuzsgsp0ZjhiYDJeEw61+eluLWpH+ulSI4o
	 6xni9FHznXdjNUq6wr4L9i5LQzKflrJuQ4Q0kcfzBzzTDlTm3Iao5spyvhYRIeg+uz
	 bSs1igcGfJIBQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 00/19] tty: use guard()s
Date: Wed, 16 Dec 2026 09:27:02 +0100
Message-ID: <cover.1797409533.git.jirislaby@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series converts most of the remaining explicit lock/unlock pairs in
the tty core and a couple of serial drivers to guard()s and
scoped_guard()s.

The first patch introduces a tty_current conditional class. It wraps
get_current_tty() and puts the tty reference when going out of scope.
Together with scoped_current_tty(), it mirrors the existing tty_port_tty
guard and scoped_tty(). The guarded block is simply skipped when the
current task has no controlling tty, so the explicit NULL checks and
tty_kref_put() calls can be dropped. It is used later in tty_io,
tty_jobctrl and fs3270, and also in apparmor and selinux (patches 3 and
4), which take files_lock of the controlling tty.

The rest are conversions of mutexes, spinlocks, RCU and tty_lock() to
guards. This allows dropping the flags variables, the unlock labels and
the duplicated unlock paths, and returning directly from the error
paths. A couple of functions are simplified along the way (e.g.
__tty_fasync(), or the rxtrig helpers in 8250 are folded into their
callers).

The locked regions are kept unchanged (except for a harmless read of
state->uart_port in patch 14, see there). In particular, everything that
used to run without a lock held (sleeping calls in hvc_close(), waking
up in vt_event_post(), no_tty() in the LSMs, work queueing in
tty_buffer, ...) still runs without the lock. No functional change is
intended.

The LSM patches (3 and 4) and the s390 one (19) depend on patch 1, so
the whole series should preferably go through the tty tree with
appropriate acks.

Jiri Slaby (SUSE) (19):
  tty: introduce tty_current guard
  tty: serdev: use guard()s in ttyport_open()
  apparmor: use guard()s in revalidate_tty()
  selinux: use guard()s in flush_unauthorized_files()
  tty: audit: use guard()s
  tty: hvc: use guard()s
  tty: tty_buffer: use guard()s
  tty: tty_io: use guard()s
  tty: tty_io: use guard() in tty_kopen()
  tty: tty_io: simplify __tty_fasync()
  tty: tty_jobctrl: use guard()s
  tty: tty_ldisc: use guard()s
  tty: vt_ioctl: use guard()s
  serial: 8250: use guard()s in do_serial8250_{get,set}_rxtrig()
  serial: 8250_pci1xxxx: use guard()s
  serial: kgdboc: use guard()s
  serial: lantiq: use guard()s
  serial: txx9: use guard()s
  s390/fs3270: Use guard()s

 drivers/s390/char/fs3270.c              |  60 ++++----
 drivers/tty/hvc/hvc_console.c           | 186 ++++++++++--------------
 drivers/tty/serdev/serdev-ttyport.c     |  36 ++---
 drivers/tty/serial/8250/8250_pci1xxxx.c |  26 ++--
 drivers/tty/serial/8250/8250_port.c     |  31 +---
 drivers/tty/serial/kgdboc.c             |  29 ++--
 drivers/tty/serial/lantiq.c             | 134 ++++++++---------
 drivers/tty/serial/serial_txx9.c        |  45 +++---
 drivers/tty/tty_audit.c                 |   7 +-
 drivers/tty/tty_buffer.c                |  25 ++--
 drivers/tty/tty_io.c                    | 133 ++++++++---------
 drivers/tty/tty_jobctrl.c               | 183 ++++++++++-------------
 drivers/tty/tty_ldisc.c                 |  35 ++---
 drivers/tty/vt/vt_ioctl.c               |  50 +++----
 include/linux/tty.h                     |  12 ++
 security/apparmor/file.c                |  19 ++-
 security/selinux/hooks.c                |  43 +++---
 17 files changed, 457 insertions(+), 597 deletions(-)

-- 
2.56.1

