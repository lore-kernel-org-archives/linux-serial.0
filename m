Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003733;
	b=LTg1lbUgOOR8KaHT9EaKk4h4CNv6++TpJB8ryXtBe86yNWCKodhYkIekITuhJ91q1lmx
	 Y3fzyHdoCRsQZSD1AmtHd+lbLn7qCwDXeS7cL39MOMXJy134/+SvoD+1EytGoVimcSxJN
	 Pl5HDowi3qOaVg0EZH/qIWn1sf/DDp8T5La0qk4ErbAUhC+jQTMZzSImdvSMVRJJIrVt6
	 A3tlBvZnGhoPdyQWEMnxP/MA7zF3wO5ReWVm1WJ3pH4Ljv1NWij+YsnaEtxYAnFiUqOQc
	 n+O8obLKLDlef4GM4xaj4By7W8bw3DDk2hBdsG7mYbudrVPMMjot+paGHt1nXTMroUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003733;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=5RX8RSv1jTcOfasLcrhDr7HGT8vgPeDxC5qAnPnGHnQ=;
	b=U4pfQsHK6dc9yAekvyWNB4Q8nTGlCmZ6gIZBIqzbWfsgSO9hRMPKkUBCQ2QTwLiwFRwB
	 PnFYmU4WFKmbyw/bCXUH8TzIcKmu+aagqvU5whAu3vLvokjZA6XTljGK14Ce58IeuDQTR
	 1Ic6prZ4cvZNLdeDQlIPAhiSQRin2NBHPfB1adstOyzwwRmyOsREMKkJmKw4cDh49pF4e
	 b51uXdij/PG6SjdEOkJfGq+LUFE/8JWvTw7AoI/3PT2EZAFgi+4IpB6rMX6Xve4dqg4Kk
	 GyB1+KrSg6qut5RqDHCAoqTByw+e0COMPu55WrehQPwkEZe82Jb8aH8guUDRItHKwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WnrAKsXP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4C4606A335;
	Fri, 11 Dec 2026 15:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WnrAKsXP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915D01F01562;
	Fri, 11 Dec 2026 15:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797003733;
	bh=5RX8RSv1jTcOfasLcrhDr7HGT8vgPeDxC5qAnPnGHnQ=;
	h=Date:From:To:Cc:Subject;
	b=WnrAKsXPO6uU2/dzOzCAPfLiEV6pkfQIEhMmgZ+2CWyy3+sJCFDFZ5+LJgP3HtAY2
	 ZijpdjrnkyCzE55HAeo2w7fDxBjt8TLosA+876igZcDzd1i3OQKgIc1iX8C48YKFms
	 Ljt/NaPhWxJDvwQZkx90rAbYuZMOjuRew8YV/4eo=
Date: Fri, 11 Dec 2026 16:42:10 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jiri Slaby <jslaby@suse.cz>, Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
Subject: [GIT PULL] TTY/Serial driver fixes for 7.4-rc7
Message-ID: <axwZ0omCWbVit01s@kroah.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.4-rc7

for you to fetch changes up to 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc:

  tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L (2026-12-08 16:10:48 +0900)

----------------------------------------------------------------
TTY/Serial fixes for 7.4-rc7

Here are some tiny tty core and serial driver fixes for 7.4-rc7 to
resolve some reported problems.  These include:
  - sh-sci serial driver fixes
  - raspberrypi 2 serial driver fix
  - hangup ldisc bugfix which resolves a bunch of reported problems
    recently, especially as numerous LLMs seem to keep tripping over
    this and proposing totally crazy "fixes" that just aren't correct at
    all.
  - vt documentation bugfix

All of these have been in linux-next with no reported issues.

Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

----------------------------------------------------------------
Cosmin Tanislav (3):
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3E
      tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on G3L

Jiri Slaby (SUSE) (1):
      serial: rp2: remove ports on IRQ request failure in probe

Johan Hovold (1):
      tty: reset ldisc to N_TTY on reopen after hangup

Randy Dunlap (1):
      vt: modify a constant prefix that looks like a ReST target

 drivers/tty/serial/rp2.c    | 4 ++--
 drivers/tty/serial/sh-sci.c | 6 ++++--
 drivers/tty/tty_io.c        | 2 +-
 drivers/tty/vt/vt.c         | 6 +++---
 4 files changed, 10 insertions(+), 8 deletions(-)
