Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709811;
	b=waPdZbADi4jk1fM05Ce4nytARXM23TRlIdfXqCSxYoRAbd6AFtUyn8benNHBYyBBE2Ql
	 +SB/xj3+xiuDtLNjPzHUnlwPnjxn9KAL6yDLe8zbUzO1RL0/ggxe4bIuonxPgPOFxH5ZC
	 7gBwmuBx2huxw4QgwCyoRauq2aEO3Ew4Q05NIdPJhKoQMDBn5pXsoSTeCnPPJN1f3G334
	 8xWN+1CDpPeFPWpDp/DdhzbfJeWwap8ejEk2hW49gf/g2kXxM9JcSaWuAigKUi42yZdM6
	 +qLsT1wHTp6eyTApCV6D0+7vRbNnGHF+ZrAfYavbeoyhLAyrCdaOTEM2ggyKIM/Tyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N8l7Nrc0jB0igkQ9i6ywd7SeD9vqLnov7msQCHg+z3I=;
	b=XwQtEqS+ROlh3ZLLPFCcXSRJLJI+on9ym/LVM5tkXpy1dOWpqAHIRHx0WroewCgtEx8L
	 3dwde1p52lA/+8Ym+U+jxRuA0rcDvc3ELFsFNO5+uA3V9rVgRspDETkLXkNt5NUhdFwhr
	 1LRxlAXnQN3rT0LXVEDfa8SvDSjtNiFCiovSSbzt8Z/sMZuq54ZImrNCdLJejr9yL31/t
	 g8myMgUweBP+ffPQ9YjGxsOSdeSNF5woFb71eQ+ivtzWSH9kn2/y2BOE8KgTl1ZjfuqJQ
	 W2F1GUw2+BS8O7J7yQJm89JPzge3SZwU1kRngIW6CftVc0LRCWKMPmE92mgHFvCMzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxwySBdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51817606A333
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 06:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxwySBdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4571F0092B;
	Tue,  8 Dec 2026 06:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709811;
	bh=N8l7Nrc0jB0igkQ9i6ywd7SeD9vqLnov7msQCHg+z3I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gxwySBdXlsQKNm3sL1GmdqoKhsiEwoiyL94C71uNGUvRCYtUuzfq0IFkKDb/GDAgT
	 OZSxfnQnt0f55F0XgzFMn5d0QrRBNpujIUHgJMJgPlugJmBhMGA59sZI4lESIa6FEG
	 1dBmZ8J811PU8GXO721Mpyn8rmzuDakgcXLup/wX+KwGD4fuC6zcIkEC3lA09ksxB0
	 njnhNR/GjDTXl9YdtJ86OFDyh9P4aAG5psm/LTSb8pDjKSAqJLSFdpngnW/2xpYvcd
	 p6kJkZbI+i9YsEghiZLsV736NG4LGM1hNWjT4LO1NBU40wFs7fLGLeShlGw0JBFWwi
	 oiZPqsSs4mqzg==
Message-ID: <sashiko-outbox-255844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] selftests/tty: test that io_uring doesn't sleep on
 a pty
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-nowait-tty-v1-6-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-6-ecbf614149f9@kernel.dk>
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
Date: Tue, 08 Dec 2026 06:03:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/tty: Makefile omits KHDR_INCLUDES from CFLAGS for
  tty_io_uring_test
- [Low] selftests/tty: FIXTURE_SETUP(pty) fails instead of skipping on
  EACCES
- [Low] selftests/tty: write_without_room() races with flush_to_ldisc()
  via usleep()
--

commit f55b7b89039a3a8eb04a082ab88885bfe23c97fc
Author: Daan De Meyer <daan@amutable.com>

selftests/tty: test that io_uring doesn't sleep on a pty

This commit adds a kselftest verifying that io_uring_enter() does not
block on a pty for writes larger than available room, writes with no
room, and non-canonical reads with VMIN and VTIME set.

> diff --git a/tools/testing/selftests/tty/Makefile b/tools/testing/selftes=
ts/tty/Makefile
> index 7f6fbe5a0cd56..d7909204f0b71 100644
> --- a/tools/testing/selftests/tty/Makefile
> +++ b/tools/testing/selftests/tty/Makefile
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0
>  CFLAGS =3D -O2 -Wall
> -TEST_GEN_PROGS :=3D tty_tstamp_update tty_tiocsti_test
> +TEST_GEN_PROGS :=3D tty_tstamp_update tty_tiocsti_test tty_io_uring_test

[Severity: Low]
Should CFLAGS append $(KHDR_INCLUDES) here?

tty_io_uring_test.c includes linux/io_uring.h, and lib.mk does not add
KHDR_INCLUDES to CFLAGS.  Building on hosts or cross-compile sysroots
with pre-5.6 system headers fails even after running make headers.

Changing this to CFLAGS +=3D -O2 -Wall $(KHDR_INCLUDES) picks up the
exported headers and avoids overwriting inherited CFLAGS.

[ ... ]

> diff --git a/tools/testing/selftests/tty/tty_io_uring_test.c b/tools/test=
ing/selftests/tty/tty_io_uring_test.c
> new file mode 100644
> index 0000000000000..c816cafae8f68
> --- /dev/null
> +++ b/tools/testing/selftests/tty/tty_io_uring_test.c

[ ... ]

> +	ret =3D uring_setup(&self->ring);
> +	if (ret =3D=3D -ENOSYS || ret =3D=3D -EPERM)
> +		SKIP(return, "io_uring is not available");
> +	ASSERT_EQ(ret, 0);
> +}

[Severity: Low]
Should FIXTURE_SETUP(pty) also skip on -EACCES?

io_uring_setup() calls io_uring_allowed() -> security_uring_allowed(),
which returns -EACCES when an LSM such as SELinux denies
IO_URING__ALLOWED.  That currently hits ASSERT_EQ(ret, 0) and fails all
three tests instead of skipping them.

[ ... ]

> +/* Without room, the write waits for the master to be read. */
> +TEST_F(pty, write_without_room)
> +{
> +	double elapsed;
> +	int nb, res;
> +
> +	nb =3D open(ptsname(self->master), O_RDWR | O_NOCTTY | O_NONBLOCK);
> +	ASSERT_GE(nb, 0);
> +	/*
> +	 * The tty flip buffer work moves written data to the master after
> +	 * write() returns. That frees room in the pty a moment later, and the
> +	 * io_uring write below would then complete at once. Refill the pty
> +	 * after a pause until a 1 byte write fails with EAGAIN.
> +	 */
> +	do {
> +		while (write(nb, self->buf, sizeof(self->buf)) > 0)
> +			;
> +		ASSERT_EQ(errno, EAGAIN);
> +		usleep(100000);
> +	} while (write(nb, self->buf, 1) > 0);
> +	ASSERT_EQ(errno, EAGAIN);
> +	close(nb);
> +
> +	uring_queue(&self->ring, IORING_OP_WRITE, self->slave, self->buf, 16);
> +	elapsed =3D uring_submit_timed(&self->ring);
> +	ASSERT_GE(elapsed, 0);
> +	EXPECT_LT(elapsed, 1);
> +	EXPECT_FALSE(uring_reap(&self->ring, &res));
> +
> +	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
> +	EXPECT_EQ(res, 16);
> +}

[Severity: Low]
Can write_without_room() race with flush_to_ldisc() and fail flakily?

tty_insert_flip_string_and_push_buffer() schedules flush_to_ldisc()
asynchronously on a workqueue.  Under CPU contention or slow emulation,
the work item can still be pending when usleep(100000) returns:

CPU0                              kworker
write(nb, ...) -> EAGAIN
  queues flush_to_ldisc()
usleep(100000)
write(nb, buf, 1) -> EAGAIN
close(nb)
                                  flush_to_ldisc()
                                    tty_buffer_free()  <-- frees room
uring_submit_timed()
  IORING_OP_WRITE completes
EXPECT_FALSE(uring_reap(...))     <-- fails and consumes CQE
drain_until_complete()            <-- times out after 5s

Because flush_to_ldisc() has not yet moved data into the master's line
discipline, the 1-byte probe returns EAGAIN and exits the loop early.
When flush_to_ldisc() runs next, the 16-byte write completes inline,
failing EXPECT_FALSE and making drain_until_complete() time out.

Polling self->master with POLLIN so n_tty_poll() flushes the buffer
work, and checking FIONREAD until the master's read buffer is full,
would avoid relying on a fixed sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-tty=
-v1-0-ecbf614149f9@kernel.dk?part=3D6
