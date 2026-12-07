Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686677;
	b=ZHe6/P7qCn+QgYSlJVNAFYASTlwUUCSiuxj6fZpG85OIXZTF6Bku9tEuDLj3oXtDLVXx
	 M0vh1WNUza94QrcqdvlWoLdDNgjq3yk+P/Aa0ei4B1Qv4oXMbD0Dskf+lte/qlKFXrWi2
	 lgtCVOu8bdcrwCJNOREKvKmuz5RXNymRnSaWiX5hxmayJ3DQwmEL0R6zt6Js8onM94DiO
	 xY7ZsH0inouMb3CoUBtU22cIhPdFCLRBwG64i2LP3qJ2D1CLTrv+QISDeAVukjb59dYN9
	 9NaxrcUEy3oLoIqhiDLQu35NupQeucge2r1fGgGqjO19yRRvJYgFFBCYxmBIQqTS/cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686677;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HjJ+KOmqbO5pyKx1qqUHvTbDR3YYTgNWGBDF+2evwFo=;
	b=OceeN+25KcbQP5B8G3Y5ZJJh9f7dXg67TCpIs3vzcJitehvvJVjg8pCwdAYhjYUsXkyf
	 ygeDt6pma5yoIWzFBef+KcbIqOrLAdwK0nXC8rVDbFjHN7QEV7m7v+xsqt21yXlDOCILL
	 lb50K2w+ySbgFcwBzlIroYrNLbvkKcNC69atYgfpsyglaibvXdLaEDUOunVi179PbJ7pM
	 hN+7nddjErJawrfOiuFfo/J/WThXX7Su4Oxw3CJvYevXeoyySXlTEVt/MfyZpEv3o7fO0
	 YVRGMghqEgIeu6lNnpSpJzAsPMEQdZ4U9jLhkiYtHgV1uOzaZpsgRjIecba8DdYYTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMD6jqIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A050606A31D;
	Mon,  7 Dec 2026 23:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMD6jqIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894C31F00936;
	Mon,  7 Dec 2026 23:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686677;
	bh=HjJ+KOmqbO5pyKx1qqUHvTbDR3YYTgNWGBDF+2evwFo=;
	h=From:Date:Subject:To:Cc;
	b=TMD6jqIld8vyrtdeFH7yUP2CzBu9pcWI1I1K9ukU8fNhUvRXMZY4LFmNeB2iTp7WV
	 GCTNc3kNM70JwcyXuQL5/7J3iRNq041wcwSijKEpxBdHOzHq6/W4IdgNCK8EbKwacT
	 jsjgDzdlXkfQMfBO9hl5fSNu7jJPdvlQcQeQtuxsT9JzinzoDyvkDxMrBmQOb+AfEO
	 erhNB5sCLaafp5gH2SYjpguYuEtGUtUF09lZW21KwLFsK3+Ma1F0KV1j07d1N1Sor3
	 4oa3o+YGfedbtncHcgaJoWmjrN81haqwGI2ntNpw6eW3uVtDMewlp9UqnGZANBxhTX
	 t/hrcmSsuSkbw==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 08 Dec 2026 00:37:27 +0100
Subject: [PATCH] tty: don't spin in set_termios() when a signal is pending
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
Message-Id: <20261208-work-tty-set_termios-v1-1-508f9914b7b0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/03M3QrCMAyG4VsZOTalqzCGtyIibU1dFVtJOn8Yu
 3dbPfHwDV+eBYQ4ksCuW4DpESXmVKPfdOAnm86E8VQbjDZDb/SIz8xXLOWNQuVYiG8xC26dDy6
 Mowl6gPp6Zwrx9WX3h1/L7C7kS7PawlkhdGyTn9qpqaqq6k9VbQPr+gHHWnGwpAAAAA==
X-Change-ID: 20261208-work-tty-set_termios-3bcfbf882f06
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3487; i=brauner@kernel.org;
 h=from:subject:message-id; bh=uks0M3O/nvGNCAGkWB6BK3+64PrZzpyG4NpxquKjbHE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrF0NPrNKr+vzyvPWkX2wTmWJtQMrYAP9O8HtMu
 TnbQ2kKetqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxdDTwAKCRCOsFbVPuyx
 LXKQEACrHwewxiHpsXwsDFYoTLY29ud5Xvi+CGncmQaUAyXV0+Mp1N+DqKj5NOZbmc7H87iHkNp
 MEnrW7GHddb+FHM/zJhBtWK6XIfpX4qCkZo0Rn57PATxw4fJDUJcehSco4UL/9ZRaegTLg4zHBg
 lKGOv4KX+YrLy8uZTBYH+J2qKUzULgxf6UeJReaac5AYYg6/Q0Qqref4zIU+4limZzGWdTkGrUD
 kLW9aCDA6+nxy3+WEfFtiSouW4ZdOA1CLC8GIPVlCMkqJIeWGxK4vzsqx11EFrSvWuzHWoQR75n
 +BYP3sm/rssgQ+iOAzBS21xAb31aTiZXunxRJl3yqyh+gR/i2ofTdR8iaXtkfiqNB1k35jt7nF7
 77q7IX3/H845xw65uhgN58zuhiEUjf4c4Cz0CokAIEs1AGRhL6TgQwgZmHxdUI1cTp81Kdflg46
 /6nZpZLBTD2eiN7b0oIImPB1IDkBK7n7W1/e+TeZ6tufVwVMkxYPwShQJeo8VvnyhVOz10ji3dD
 Dpe2REySDxrkVdTM+6YRhssAty8gR79SkVbUD/hrNa/E8V1YlvrJL+EkJ/PQioS6MT44Who5jE6
 2PFvoftQfysI53fpXa09CP+3tVIbMIgUcAMpqrjlfy5Vg6n08o+1rOKPIqQOklKkNumvL+grcUB
 7a/Uz6CEou9/w3Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

TCSADRAIN and TCSAFLUSH make set_termios() take the tty's write lock so
no writer can sneak in while the termios is changed. If someone else
holds the lock we sleep in mutex_lock_interruptible() and if
tty_write_lock() fails we jump back to the top:

    retry_write_wait:
            retval = wait_event_interruptible(tty->write_wait,
                            !tty_chars_in_buffer(tty));
            if (retval < 0)
                    return retval;

            if (tty_write_lock(tty, false) < 0)
                    goto retry_write_wait;

But wait_event_interruptible() only looks at signals when it actually
has to sleep. If the condition is already true it returns 0 right away.
And for ptys and virtual consoles it is always true. Neither implements
->chars_in_buffer() so tty_chars_in_buffer() always returns 0.

So once a signal is pending wait_event_interruptible() returns 0,
mutex_lock_interruptible() fails right away because of the pending
signal, and we go around again. We never return to userspace so the
signal is never delivered. That includes SIGKILL. The task spins in the
kernel at 100% CPU until the writer drops the lock.

Freezing doesn't work either. The freezer sets TIF_SIGPENDING as well,
so the task starts spinning instead of freezing and freezing its cgroup
doesn't complete until the writer lets go.

And the writer can hold the lock for as long as it wants. A writer holds
atomic_write_lock for the whole write() and sleeps with it held when
there's no room. That's the case when the output is stopped with Ctrl-S
or when nobody reads the master side of a pty. So any unprivileged user
can do:

(1) Open a pty pair and never read from the master.
(2) Fill the slave from one task. It sleeps in write() holding
    atomic_write_lock.
(3) Call tcsetattr(TCSADRAIN) on the slave from another task. It sleeps
    in mutex_lock_interruptible().
(4) Send that task a signal.

and end up with a task that burns a CPU and can't be killed. That's a
DoS. It can also happen by accident. stty(1) uses TCSADRAIN and
getpass(3) uses TCSAFLUSH. A signal that hits either while another
process is blocked writing to the same terminal is enough.

There's nothing to retry. tty_write_lock() is called with ndelay set to
false so it can only fail because of a signal. Return its error like
its other callers do. The signal is then delivered on the way out:
SIGKILL ends the task, with SA_RESTART the ioctl is restarted and goes
back to sleep, and otherwise tcsetattr() fails with EINTR.

Fixes: 094fb49a2d0d ("tty: Prevent writing chars during tcsetattr TCSADRAIN/FLUSH")
Cc: stable@vger.kernel.org # all LTS kernels
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/tty/tty_ioctl.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/tty_ioctl.c b/drivers/tty/tty_ioctl.c
index 90c70d8d14e3..178eae9a6b39 100644
--- a/drivers/tty/tty_ioctl.c
+++ b/drivers/tty/tty_ioctl.c
@@ -485,8 +485,9 @@ static int set_termios(struct tty_struct *tty, void __user *arg, int opt)
 		if (retval < 0)
 			return retval;
 
-		if (tty_write_lock(tty, false) < 0)
-			goto retry_write_wait;
+		retval = tty_write_lock(tty, false);
+		if (retval < 0)
+			return retval;
 
 		/* Racing writer? */
 		if (tty_chars_in_buffer(tty)) {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-work-tty-set_termios-3bcfbf882f06

