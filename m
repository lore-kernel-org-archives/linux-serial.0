Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797828352;
	b=z1Wk2k74DId+EhaXLXkExKioYaxdsZqXAmBEiII4obIbin5bTrrmEN5N7YEKdA7bZ6xH
	 S8ecj9Lb4Q1k8jVUiZvxbAVqR7yXx1LeHTj+yCpMYA8ZAp6ZTJj5ODqhktnmusM1cawPA
	 WnNeR95QwlUAA17/i3bN5dr0Yz2N65s8fpAaQiu7fUVGzrGAA/K5aYw3ShgWWhxpAzAfK
	 NcMjx1D3vqTfwLGSjAncpUJOthxRD1AS8tTEDHgTJWOz6+OvCcphUdTycc4AtmaUS7YtZ
	 abMNcdJBMBwmsw20AeN46IMm8XflFMOonWVP/ar5Ams3mGjjKA7sXTDebI4BlcuU55Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828352;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zvQHCrYtLCtiR1iWwsU3OuapzN6U3jgvvwWCkZQeRYA=;
	b=NZlEnNBuFgQP+JxreQCYs0SaXI4vH5Zgy+uTMswblSd1by5htktwxyuy7uYodUC2i+Js
	 1gWHWL4VG3jLj2f7347/QGiYdt1+GbF9sOrAJhpBPW5xAp1P27V2oXbCD59GPksXLbzdN
	 ryJJYiwJoEVXn2rQNuo7xq3xGzIfiqcjeAZaK3QgxMwllGRTN0thC9zy1cnXev907ikeC
	 qaF2iJUZ5qtJKOaO+z2jnDdnuHhpGLYKUqpmwMHUibF92bmTeI+bqKC28tDrlKEw5051A
	 adPPveaCTiyfw3/u9nAojxPt8DOB07lJixL69QR01F3Uwl47k7TUjwOaxoUbTeXX/Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omVGvvXt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A662606A31A;
	Mon, 21 Dec 2026 04:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omVGvvXt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797828352;
	b=JXlFObjIxMVxT5gf8DCWSGd3c4cstY17Yhv4DFem8oihVopPz+SGNDhxpvQ4EouqTGFp
	 SFiR5y4LWSr8cFqIu+3PVTXD46cKZMyE2ef3gIQuDJHfcm3I9OK/pAH14VDjpLPOY/7sM
	 esPV9ynMvCaaF88l1NDbXOCa/SAr3If8aHD7FMT49LintOChuafYSByqHPuXviy5oD/dD
	 pnZAmKmp0yc3vJK0UyJOR7VxDNBB8UWqkIbdJQUJXaLB6/wSPfTDmN1IEKnxQA2kTW3kz
	 YX6/yBk5zbsy+lPEQEcB1bR+j84aoL/OYUZwJ37/ZCmtC2rbRNZJ26tzBRSiVjJzikw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797828352;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zvQHCrYtLCtiR1iWwsU3OuapzN6U3jgvvwWCkZQeRYA=;
	b=eR++OSl2k4Z1IkiYeHqqkFe8lKevhL4q0sC0M5V5r1oKF1uphzfgbUHnV14irYjTFzNp
	 DLUXMoelGlW6fD4MBqNlje35Do8Td/UaDqGZeRWq0tHOAaHbIp1Sq0d7K2GKiAmYTqHIs
	 e10QI7MxjobL/3vPhE+AbV3cawYGEMRu9hVyW74mToya/YwyATwm0f1NY0QRaNLB/dQbc
	 NnDpN/LOFiRDyukmJKjC3cmucl8WkoLvQSC75in9frqgFzAPyeoA6N2wAfnsdQ6mDJwYz
	 F86c4lAV4K1vTXowUi2Ky/A3tzKMuvv9XZ+IK/T4LlByfWBg2SKYlY3gNhkfXXoRXqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 662EE1F000D9;
	Mon, 21 Dec 2026 04:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797828352;
	bh=zvQHCrYtLCtiR1iWwsU3OuapzN6U3jgvvwWCkZQeRYA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=omVGvvXt5UT7vm8vJyzzHCPBRgoZGeVe8bNLGdfca8KRKb9GJn0TW74lMckm4gnxr
	 PIRpqQ6pu2SXVPBvgBQYkLG90a9xF2xSj/6Xb3HVCCTvmCDOsu14hcjU1RR07fSURM
	 93USlnHQbZ8yeD8XJVBnUM04zImVF651zpBiAaU77sQtrA3ecqZHqqQIns66zn44MM
	 HzGjimJF0B1f6+/lT5C2OpP79l3OjR0zZ0d3iLPdYA31/+hhQ0TC3eNDRMlOrexZR5
	 kY+GhiipRXTgTp7/UTsiCersgSuulOhJYv7ATq19moKkcVSw7DN2RJ4/UigLugEgOX
	 DZpCvsz6wo9KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2B2655EF0;
	Mon, 21 Dec 2026 04:45:50 +0000 (UTC)
From: Zhuangzhuang Wang via B4 Relay <devnull+2509741240.qq.com@kernel.org>
Date: Mon, 21 Dec 2026 04:45:50 +0000
Subject: [PATCH] tty: pty: Handle flip buffer allocation failures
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
Message-Id: <20261221-ptyfix-v1-1-ee768ff319d1@qq.com>
X-B4-Tracking: v=1; b=H4sIAP2uKGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMD3YKSyrTMCl1zSxOLFEsTo7RUUwsloOKColSgMNig6FgIv7g0KSs
 1uQSkW6m2FgBpyz0zagAAAA==
X-Change-ID: 20261220-ptyfix-7948d942fe58
To: jirislaby@kernel.org, gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zhuangzhuang Wang <2509741240@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797828350; l=7809;
 i=2509741240@qq.com; s=20261220; h=from:subject:message-id;
 bh=omjWeTqgUPzjVXpgp5HAmi/BHtRka5gY7v0Mfp5Mol8=;
 b=WQQ2svc7i/fafaTje9Tn5EXzBrB3dsETsU6PPV1bnPRN/MgfVlnhGlk0rt3tbwsG2CPQEKSKP
 D2vjqDKx5QIBpU4g0mKTRqEUYaVvkNU5LOmkD2w6VFdsiwL+kHCud67
X-Developer-Key: i=2509741240@qq.com; a=ed25519;
 pk=TOp+GjtaDk2Y9UhlGweNV+/YgF4nwjd0NJyI74uYls0=
X-Endpoint-Received: by B4 Relay for 2509741240@qq.com/20261220 with
 auth_id=1940
X-Original-From: Zhuangzhuang Wang <2509741240@qq.com>
Reply-To: 2509741240@qq.com
Content-Transfer-Encoding: 7bit

From: Zhuangzhuang Wang <2509741240@qq.com>

pty_write() queues the data for the other side with
tty_insert_flip_string_and_push_buffer() and returns the number of bytes
that were queued.  When tty_buffer_alloc() fails, the data cannot be
queued and 0 is returned, the same value as for a flip buffer that is
full.  The callers cannot tell the two apart.

Without OPOST, n_tty_write() calls the driver directly and leaves the
loop as soon as the driver returns 0.  A full flip buffer is drained
later by flush_to_ldisc(), and the writer is woken up once the line
discipline has consumed the data.  After a failed allocation there is
nothing to drain: the work item finds no data and nobody wakes the
writer on tty->write_wait, and the allocation is not retried.  write()
does not return until the process gets a signal or the tty is hung up,
and it keeps tty->atomic_write_lock all the time, so a second writer on
the same tty is blocked as well.  Every write() to a pty master takes
this path: the termios of the master is fixed with OPOST cleared (a
tcsetattr() on the master changes the slave).

With OPOST, process_output_block() passes the return value of the driver
on to n_tty_write(), which then tries the character it could not write
through process_output().  do_output_char() ignores what tty->ops->write()
and tty_put_char() return and reports the character as written.  All
characters are dropped silently, and write() returns the full count
although nothing was delivered.  This is the path of a write() to the
slave of a pty in the default termios, for example a shell running in
the pty.

Return -ENOMEM from pty_write() when nothing was queued although the
flip buffer of the other side has room left, so that a full buffer (0,
wait) and a failed allocation (error) can be told apart.  n_tty_write()
already passes errors from the block output path to the caller; let the
single character path pass errors other than "no room" (-1, -EAGAIN) on
as well.  write() then fails with ENOMEM instead of hanging or losing
data.

Verified on v7.4-rc7 (741be8d29b7e) with failslab, restricted by its
stacktrace filter to __tty_buffer_request_room() so that every flip
buffer allocation fails (tty_buffer_alloc() is inlined there).  A print
in tty_buffer_alloc() confirmed that this is the allocation that fails.
With the allocation failing every time, write() to the master does not
return and neither does write() to a slave in raw mode, while the other
end receives nothing; write() to the slave in the default termios
returns the number of bytes given, and the master receives nothing.
With this patch all of these write() calls fail with ENOMEM.

Signed-off-by: Zhuangzhuang Wang <2509741240@qq.com>
---
How to reproduce (kernel with CONFIG_FAILSLAB=y and
CONFIG_FAULT_INJECTION_STACKTRACE_FILTER=y, as root):

  D=/sys/kernel/debug/failslab
  awk '$3 == "__tty_buffer_request_room" { s = $1; next }
       s && $1 > s { printf "0x%s\n0x%s\n", s, $1; exit }' /proc/kallsyms > /tmp/ttyrange
  echo 0 > $D/task-filter; echo N > $D/ignore-gfp-wait; echo 24 > $D/stacktrace-depth
  echo 1 > $D/interval; echo -1 > $D/times
  head -1 /tmp/ttyrange > $D/require-start; tail -1 /tmp/ttyrange > $D/require-end
  echo 100 > $D/probability

Then open /dev/ptmx, unlock it and open the slave: write() to the
master, or to the slave after cfmakeraw(), does not return; write() to
the slave in the default termios returns, but nothing arrives on the
master.  echo 0 > $D/probability ends the injection.

The stacktrace filter is needed because tty_buffer_alloc() is inlined
into __tty_buffer_request_room() and allocates with __GFP_NOWARN: there
is no symbol of its own to aim failslab at, and failslab does not print
anything when it hits.  Restricting the injection to this call site also
matters: file_tty_write() allocates a copy of the buffer for every
write(), and when that allocation fails, write() returns ENOMEM before
the pty driver is called.
---
 drivers/tty/n_tty.c | 29 +++++++++++++++++++++--------
 drivers/tty/pty.c   | 12 +++++++++++-
 2 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index e6a0f5b40..350c6cab4 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -402,7 +402,7 @@ static inline int is_continuation(u8 c, const struct tty_struct *tty)
 static int do_output_char(u8 c, struct tty_struct *tty, int space)
 {
 	struct n_tty_data *ldata = tty->disc_data;
-	int	spaces;
+	int	spaces, res;
 
 	if (!space)
 		return -1;
@@ -415,7 +415,9 @@ static int do_output_char(u8 c, struct tty_struct *tty, int space)
 			if (space < 2)
 				return -1;
 			ldata->canon_column = ldata->column = 0;
-			tty->ops->write(tty, "\r\n", 2);
+			res = tty->ops->write(tty, "\r\n", 2);
+			if (res < 0)
+				return res;
 			return 2;
 		}
 		ldata->canon_column = ldata->column;
@@ -456,7 +458,9 @@ static int do_output_char(u8 c, struct tty_struct *tty, int space)
 		break;
 	}
 
-	tty_put_char(tty, c);
+	res = tty_put_char(tty, c);
+	if (res < 0)
+		return res;
 	return 1;
 }
 
@@ -468,7 +472,7 @@ static int do_output_char(u8 c, struct tty_struct *tty, int space)
  * Output one character with OPOST processing.
  *
  * Returns: -1 when the output device is full and the character must be
- * retried.
+ * retried, other negative values are errors from the driver.
  *
  * Locking: %output_lock to protect column state and space left (also, this is
  *called from n_tty_write() under the tty layer write lock).
@@ -476,13 +480,15 @@ static int do_output_char(u8 c, struct tty_struct *tty, int space)
 static int process_output(u8 c, struct tty_struct *tty)
 {
 	struct n_tty_data *ldata = tty->disc_data;
+	int res;
 
 	guard(mutex)(&ldata->output_lock);
 
-	if (do_output_char(c, tty, tty_write_room(tty)) < 0)
+	res = do_output_char(c, tty, tty_write_room(tty));
+	if (res == -1)
 		return -1;
 
-	return 0;
+	return min(res, 0);
 }
 
 /**
@@ -2338,6 +2344,7 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct file *file,
 	const u8 *b = buf;
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	ssize_t num, retval = 0;
+	int res;
 
 	/* Job control check -- must be done at start (POSIX.1 7.1.1.4). */
 	if (L_TOSTOP(tty) && file->f_op->write_iter != redirected_tty_write) {
@@ -2374,8 +2381,14 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct file *file,
 				nr -= num;
 				if (nr == 0)
 					break;
-				if (process_output(*b, tty) < 0)
-					break;
+				res = process_output(*b, tty);
+				if (res < 0) {
+					/* no room: wait and retry the character */
+					if (res == -1 || res == -EAGAIN)
+						break;
+					retval = res;
+					goto break_out;
+				}
 				b++; nr--;
 			}
 			if (tty->ops->flush_chars)
diff --git a/drivers/tty/pty.c b/drivers/tty/pty.c
index 9a37008c4..5981596a2 100644
--- a/drivers/tty/pty.c
+++ b/drivers/tty/pty.c
@@ -113,7 +113,17 @@ static ssize_t pty_write(struct tty_struct *tty, const u8 *buf, size_t c)
 	if (tty->flow.stopped || !c)
 		return 0;
 
-	return tty_insert_flip_string_and_push_buffer(to->port, buf, c);
+	c = tty_insert_flip_string_and_push_buffer(to->port, buf, c);
+	/*
+	 * Nothing was queued even though the flip buffer has room left: the
+	 * allocation of a new buffer failed.  A full buffer is drained later
+	 * and that wakes the writer, but nothing retries a failed allocation,
+	 * so report it instead of leaving the writer blocked forever.
+	 */
+	if (!c && tty_buffer_space_avail(to->port))
+		return -ENOMEM;
+
+	return c;
 }
 
 /**

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261220-ptyfix-7948d942fe58

Best regards,
--  
Zhuangzhuang Wang <2509741240@qq.com>


