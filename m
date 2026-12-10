Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930922;
	b=Wg//I/icZp5D2Bb//HhQA4b1Cy+KskUzgbSsSVCEE5CKoqrAiUPqWAjgfyzSNpYNyfLP
	 V7mwi5V455IJbMgaN6CkdEUvU8p+en8wd8hHB7g64x0sWjR0KWxYuxvcagZ+q2Djf6WSt
	 qTzn2UDyLzD2Jy0VaMNtAn5YLmq9/KNN+yzNl11+EMOt5A1TFVHeAWNay9IHH+YUR5vQC
	 i7AuBLIxOpW1DBp0GR2l000q3Yl0tjOgPG+9VzKHAge1lM8yJI0GOonjtiK5CrlQ8eJ3Q
	 Ycbc7BaVcdgOBg1fG5r73+V/kN++Xrf7FonsB2vDhkNXp9V9PRGKpHQqDjC+0Rfai1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
	b=uYGnKluFnQfzoxn8Tu3raXqjFWMe1nCQxHEHyNeIdjOr6wqHnb+7erwjiGoLr1m0iLbj
	 na6qIfuKXRq+nI8iVbdEXRhQtd/RfGddnuqfDdMPVYNS5wgIoxZhz7rmy7Mu0Eh0Jar1N
	 5zrY3+Sjo/0T11jOZVSzg9KwsJmvWJ8fgjST4s4mkg04wYSyAy2T7fi0+a6ika0PLwXHv
	 k1AvmKYWaISN2i9magNDweaAb86nk9XfgNi215xWANVcbZhildsApQ2Ym+BIZhozhm9MP
	 GSNEJqIh5N3Tybm7gKNkhGx84muoMVUrF4jVzJ6p5C+e3xqO8IkeE1b+AOCAt5JzvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtZmAFdG;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB6C606A682
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 19:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB6C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VtZmAFdG
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6b1afdf5196so78608eaf.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 11:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930921; x=1797535721; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=VtZmAFdGSSmZSa9zU0Wb5O37hUO4zNNt1SkDDZeRPEn32hZnYLWVtzJ+UJGrlg7im+
         LtpyxFVZi+QLeQyPG+2XAPQZUxLALGaIdqHrMV/wL2+Iq14awib25ixoT1nYFSlN0DKK
         w+auv1jen7aHN6WUFAeltqLGOteWoWZnywmKW83MuQ3cwrhMy/9RhUAYLqvZ5qkrvAgM
         daQOn5uNnypqYBd7imuN4td8Jx7vEAUQngNrBs4nt9q0zUd2huMXFvfhabBhCrSGEghv
         jzujv/AtbTvkOFrstpZvNy/dsmbxK9w/5aoHc4dD0IHxwjtN4Rq1CGqflCK/eV+3OS4Q
         k99A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930921; x=1797535721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=20MiRYg6iRCuTkiNHncQJ38RD1e3P9Wi4jaddTOXre0=;
        b=q3dHt0qGpxNGa5INlIqycVoUg2LLIxtBa3SO2VuPiNKOtnQRJ8Bkb4gNyKSR+VB8OX
         TCpgPKItUIcE+MXVTR195PmCqjifSql4JUL3+asahmVoK5nPJtS4gZ/7mJXLZSoDfqcs
         XatlYQ6iJ0L2xVV5XONSzRex3X1gFgIDmKT23vOipWugRyUasNcnabdrzlithwCBGoP+
         gqOXUqbSFmVtUlzTwDwKGdByki3layQe006EdhATPsd9T/XzQVFwBrLj4Oq7N+lV/K8h
         sJvWphG1EDbfkmXOTe9WXfxjb72a4IuI18HNTSV+EaFVp6YzuQKZWZu5X8bG6ZnMfNbR
         yDug==
X-Forwarded-Encrypted: i=1; AL+hErG/zP8H5K9r88T5fTZyfD+7SYztj4EfhIggdGpdJYF7CxdCZ8+X5CzVlO99DVwqailRMsti79PqYobJdo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZdApX3OyMwaIzUHdZsO8MShAZItUpX4cdJD+HbyGL/Bc4GIJN
	AaCNKQYhe/TWevt5tb7+LC0zhQhfNKdzY5DPxEgWU+UK0hr92jKmoPcR
X-Gm-Gg: AZFdTZebIk8xPOfEiPU+WTidwYys2JLUaa+MJ9kjQ2tvGbWSts8K7o+iBcPHgXaVqA+
	+qK5qpnJBW2X6pG5mgiwM4ewOI4NXyZHy9CZRxwM7dZrj/Js7LuSaNk6zqAa90N8YoLUyOaISGU
	uTi3nZGXXE/syNO4EskIpx151l5QS5P3kAhC0QQl02AMiJr3O091W3q9UoebWrFcuxL2fH0PPii
	Hj9/dWemuDmGUyiS8MIOXwkLiTBO8YOcVVPWtUQIvMbXzELLnnpQzJjidQlgk3T98nuKWj1Y8jU
	AoEUAmMHEprp2pyk4TWjjPagf50I2kMCRUqZ/zALRMuldo0FzaM91TpQUvB4RZo53A9u14mZAnm
	zq2422Pe58xEZXmcgNqzqW+7THUfrQ2hJnn7tzgumHnXHCelyAHTpzUJ84rjdgLYg3kBij6n7vM
	iKZE+DwuSjKKmD1cSx4pykLHKcChw2YELtYmpXHCH1FR1SjPTMrjEDPPAfOlB2cQLVDyCHFTn/H
	BsmAU97YrhwL/ASRapHNBcgWTWJtpQpsQq3Qxrvvh2k43KGLSjJSnlv1I8AoSvKMnrY1sqY6AS9
	R6U9AOvydL8iWxcLA+BUDV/fSzj9jCC/9SEBBBvJegTKb+1yewo8X/ld2bSu04qdptz4OTOZGOD
	887Z+aJu3iH4PvZIMNg69oZ/vGVkbZwrOwt4EN/HA4j82vxNxFi24dQN1IG5aC31NJ3LrpNV0SM
	jQB1bRKgwG4j5e4IcBiMOQjp2Mj1tkcVaXk6KbwLh+51qiMlVpysOZY7SaB7zqQX3RgBJ9w3snB
	+xd
X-Received: by 2002:a05:6820:c2ca:20b0:716:cf77:fa7d with SMTP id 006d021491bc7-71c29bf76ebmr3886325eaf.43.1796930920661;
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/8] serial: add atomic framed transmit with 8250 DMA
 and io_uring
Date: Thu, 10 Dec 2026 12:28:30 -0700
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ7CIBREr9Kw9htALcSV9zBdUPi235TWADY1T
 e8u1L3JbF4y82ZlEQNhZNdqZQFnijSNGeShYrY3Y4dALjOTXNZcSwHx3XpKUGZmgEcwHh2kBWY
 BGvWplVJJYWuWBa+AD1p2+b35cV4/0aZiLI2eYprCZ3+fRentR0Jy/e8ohwNXVqnL2bUO8dZ5Q
 8PRTp4127Z9AWc8eyrWAAAA
X-Change-ID: 20260821-submit-serial-framed-tx-v1-8e83b22721c6
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Some UART protocols use idle time on the wire to delimit frames. They
need each frame to be contiguous, and the idle interval must start only
after the last stop bit has left the transmitter. Ordinary TTY writes
can be split across driver refills; tcdrain() does not reserve the port
through the following delay.

TIOCGSERMSGCAPS reports the port's limits. TIOCSERWRITEMSG submits an
ordered array of opaque frames, either as an ioctl or as the cmd_op of
IORING_OP_URING_CMD. Each frame requests a guard after physical TX empty
and can also specify a minimum interval from its start to its boundary.
Serial core copies all input before acquiring the writer lock, drains
older output, and holds the port through the final boundary. Progress
counts complete frames and their payload bytes.

Standard DesignWare ports opt in. The 8250 implementation can prefill a
FIFO or submit a whole frame in one DMA descriptor. Frame data sits
after the TTY FIFO in the same TX allocation, so echo can queue without
changing a frame in flight. Software RS-485 direction changes bracket
each frame when supported. The io_uring path uses unbound workers for
blocking TTY commands. Applications using TOSTOP must use the
synchronous ioctl so job control runs in the calling process.

For Modbus RTU, for example, userspace supplies the ADU including its
CRC as one frame and requests t3.5 as its guard. A related earlier
discussion considered a global inter-character delay [0].

[0] https://lore.kernel.org/linux-serial/200802181336.26328.rgetz@blackfin.uclinux.org/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Drop the explicit UAPI version fields. Use reserved fields and flags
  for compatible extensions. Limit a message to 64 transfers and 4 KiB
  of payload, and cap its execution deadline at two seconds.
- Require write access on both submission paths, copy input before
  locking, and validate the active hardware limit before taking ownership.
- Reserve time for each frame using its FIFO or DMA timing reference
  and the RS-485 direction delays. Count only complete boundaries.
- Synchronize flushed ordinary DMA before releasing RS-485 direction
  and timing the first guard. Restore ordinary TX service if the handoff
  is interrupted. Keep ordinary and framed DMA states separate.
- Allow unbound workers for device commands, preserve the worker class
  across links, and restrict async serial writes to TOSTOP-clear TTYs.
- Link to v1: https://patch.msgid.link/20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com

---
James Hilliard (8):
      uapi: serial: define framed transmit message ioctls
      serial: core: add atomic framed transmit execution
      serial: 8250: implement contiguous framed transmit
      serial: 8250_dw: enable framed transmit on standard ports
      serial: 8250: transmit complete frames with DMA
      tty: forward io_uring commands to drivers
      io_uring: allow device commands to use unbound workers
      serial: core: submit framed messages with io_uring

 arch/alpha/include/uapi/asm/ioctls.h   |   2 +
 arch/mips/include/uapi/asm/ioctls.h    |   2 +
 arch/parisc/include/uapi/asm/ioctls.h  |   2 +
 arch/powerpc/include/uapi/asm/ioctls.h |   2 +
 arch/sh/include/uapi/asm/ioctls.h      |   2 +
 arch/sparc/include/uapi/asm/ioctls.h   |   2 +
 arch/xtensa/include/uapi/asm/ioctls.h  |   2 +
 drivers/tty/serial/8250/8250.h         |  20 +-
 drivers/tty/serial/8250/8250_core.c    |  29 +-
 drivers/tty/serial/8250/8250_dma.c     | 126 +++++-
 drivers/tty/serial/8250/8250_dw.c      |   7 +-
 drivers/tty/serial/8250/8250_port.c    | 178 ++++++++-
 drivers/tty/serial/serial_core.c       | 708 +++++++++++++++++++++++++++++++--
 drivers/tty/tty.h                      |   3 -
 drivers/tty/tty_io.c                   |  45 +++
 include/linux/fs.h                     |   2 +
 include/linux/serial_core.h            |  75 ++++
 include/linux/tty.h                    |   3 +
 include/linux/tty_driver.h             |  15 +
 include/uapi/asm-generic/ioctls.h      |   2 +
 include/uapi/linux/serial.h            |  49 +++
 io_uring/io-wq.c                       |  15 +-
 io_uring/io_uring.c                    |  58 ++-
 io_uring/io_uring.h                    |   3 +-
 24 files changed, 1287 insertions(+), 65 deletions(-)
---
base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20260821-submit-serial-framed-tx-v1-8e83b22721c6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

