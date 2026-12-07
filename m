Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679172;
	b=iBUPJ15tknd+1O3/bHVWbUumwlKaFrYIbuNxX0pfoAZlpO+g8ku6iAli4GXXkZ1lsulI
	 PtVfVie2WNBNdQqBcueQdIlWaFyn0VDAMqj2aw2wIbyWi63w0QYXOeZeHCCp4zNMg0Xbe
	 9dvKXQDuDhU2BCO9sGx0wMCrDnTse4lKFBeKs9KPMqNoSp6SF1IPxjgNNfXSt658kEfXc
	 1iLLxvrbTSc4ifh/H5GuAYopNHtKwaU4aj5Y+M/CC7mzaY4MOWVw0z4Vd2Hw15eoYiq2C
	 lfD9uCYlCJ5oPI/eiQmuDpL5scSvZK+crkmu3XuCSuIkdf9bZQeSHhsvC3vzlWXGtDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1CS6YC8CwtzPt6hl7T/J5BNeAejbPCQwUuKGySb6Yk4=;
	b=U2wKLfADBuFrScO2tg/nIwL3NFiVaCMYWGUbBAznqbr9ZNdsqYzna0OUDJmciUOJE9Lc
	 CVyWAQlUzWepRns2DFGhbZIVt045DTIcNR2setVe4PPeNuf+Ep870OuzRvwHxhEpwAIHq
	 o4VxKWeHHvu3DCmztI704VWuwq2XR1jVXliZo6hUTKYhr1u7p/h/sV80A5mWX3ulU3It4
	 5YJWPAqYCBd5VpZptD5GNStBy+EhiTU/pK/pC3rXJF95kTrXi3eG4bxxscc8odDAb+2Y1
	 +JGC1Z5NWUX0zF+erCaO0CGq+PNJQ6mvTwRQPS7DIuzZ9SlRXAJeUrkw0zTfnqKqQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jz9h+bfO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43649606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43649606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jz9h+bfO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso6706164eec.0
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679170; x=1797283970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1CS6YC8CwtzPt6hl7T/J5BNeAejbPCQwUuKGySb6Yk4=;
        b=Jz9h+bfOr123NlIFSVpLFv4Q5KpxSGoMB9mUrohppCxPR7wc51cvWCXQvFo0lSpBGQ
         HhGlRYKjKf7Y099AQTkUMeBtDyWp0gH4DeSSF9JnEBBAia2PRxmILEczE2yNeYsjIiO3
         jaPPvHGY3zeskHXl8KYk6r8xmE0QP6L/X14HbDknkPD/LUvZ1HYIjzjDaqPyPSbrowG9
         cNOfWOawKlJ7sqHyK2HCcIq8br4cqlpugurBzRP1lY9ODrFhSmbhxsQTctGea+h7fk8V
         w2ClJvYy/fVCv3mgZmvNStWqoMaZgP/TP4EM+kJYj4Pmh6uihSw/YlqcoDrEYZWyRntV
         0RsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679170; x=1797283970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CS6YC8CwtzPt6hl7T/J5BNeAejbPCQwUuKGySb6Yk4=;
        b=WWbgBQNHUEgCr+A3RTzmJMUP2b1njh7XrKDRdDeHQkPqrGAMW6RgdHE+L5E6Vso8S5
         IKkXjkLZ3ZA5BWGQY9UcYfjUjkSd9V3fY5j9mdXtOFqDxMjf4j/12cN8atURdYVddDCk
         7oHveh2cOEi7YpHPGVEQePaKc92XeqXA8s1LfQlGW4ASV9YjYSjfdU9/GOGn42mhZVKt
         hn+AV34CTAUVx+0PWzTtrHup0l0vSerqHOkw+stJT5VCs4lCfe/sZNC5DOmCGizbAWMo
         OtM9aZK/KDDLVpK2KRx3G/gIeqilXPAab3FXMfOFPvhrMBquEDWE0DPjRy6uvbHBYPm6
         k+7Q==
X-Forwarded-Encrypted: i=1; AL+hErEyiDNZMALwrtHp1xjMiKk64rXgoBxBMr2bn86Pp85G2S+e4o/+9J9OV36bH6+dyC4u0jlYX6E7NxFOD4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFCg5L2SnxDtD4YhKMq0C4kv4sq+8B0+shMrWkxU0hElmy78Qn
	axyzh67eOqQuo2UrDoI9ScbFJjgRKyain5FE28tFUMWxbG7mPjw7byGQvuQfA0fEX6c=
X-Gm-Gg: AZFdTZf/H+5JBXKmVqoQQfRzbNCbJj197DKI60FzSpdUEQFm8SIGwzL5yTsLcyrYu9k
	o6/UQGRvN/UleRy4ImtiWmecPeQs0+bHYEuc+7cKPGAz03HTEn26D0qRPYTcx5nrpgBWLe+2aoz
	ekVO8wIrDgeyB054h0cj4YWSAOOgNB5SaTMrlH/yI2RacHyIH7vltzW4xKH0L3RQDx0bj4pHLAP
	Ta8DSI5EJjJhlSh7viUWHXREun7QLnzVe/Zf7czgwRvRUlOaQiNe3IpILysqCXUTUWBiiepdr2P
	4ofQHZBZ6AR9dbt5MtUtVL0y5El2CvJ2uQXPI8PT1FQjDZ9fDrcIVkkWAWEeaVSBTnwarHIaQQF
	Q+SqjU7KLLOHNaDooAyVUMOqUJE5Ez4TaFl5atzG+B+9GLG9bubw7AkrR1jLENe415uHGztLXh4
	XEflqQ5M3MqD34PQIQ3wIM76iX//2x2oRMS5fxpmSRL9pg8GKjYwAQxg9qAs+nDZCZe5ksRPnZ0
	df8joxUnNlJCvBvE2FI0+qxiOe06QtHDZliMjPEHAyg2lb3xRgSH2KHP5b+PK5tHHjvosTaH+4e
	ud+UZtNrsgYEPuGAQ7ORLKLl5y6SRcxDXS/ylLqdBH2/DQFmtycdgOGiPG6WS2TYDRtKb2QuQFe
	Wn93PGPAonpB+RRG3mf/fhQX9wEP5y35aGdUAh3hD6gkGPoZI
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr12887337eec.14.1796679170083;
        Mon, 07 Dec 2026 13:32:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:44 -0700
Subject: [PATCH 6/6] selftests/tty: test that io_uring doesn't sleep on a
 pty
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
Message-Id: <20261207-nowait-tty-v1-6-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-serial@vger.kernel.org, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

From: Daan De Meyer <daan@amutable.com>

io_uring issues a read or write to a blocking tty inline once poll
reports the tty ready. Let's check that io_uring_enter() returns at once
for a write larger than the room in a pty, for a write without any room,
and for a non-canonical read with VMIN and VTIME set. Without IOCB_NOWAIT
support in the tty layer, the first and the last test sleep in
io_uring_enter() until a SIGALRM interrupts them.

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Daan De Meyer <daan@amutable.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   2 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 258 ++++++++++++++++++++++++
 4 files changed, 261 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/tty/.gitignore b/tools/testing/selftests/tty/.gitignore
index 2453685d2493..47ab63f51f07 100644
--- a/tools/testing/selftests/tty/.gitignore
+++ b/tools/testing/selftests/tty/.gitignore
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
+tty_io_uring_test
 tty_tiocsti_test
 tty_tstamp_update
diff --git a/tools/testing/selftests/tty/Makefile b/tools/testing/selftests/tty/Makefile
index 7f6fbe5a0cd5..d7909204f0b7 100644
--- a/tools/testing/selftests/tty/Makefile
+++ b/tools/testing/selftests/tty/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 CFLAGS = -O2 -Wall
-TEST_GEN_PROGS := tty_tstamp_update tty_tiocsti_test
+TEST_GEN_PROGS := tty_tstamp_update tty_tiocsti_test tty_io_uring_test
 LDLIBS += -lcap
 
 include ../lib.mk
diff --git a/tools/testing/selftests/tty/config b/tools/testing/selftests/tty/config
index c6373aba6636..7e63e1cf3e8f 100644
--- a/tools/testing/selftests/tty/config
+++ b/tools/testing/selftests/tty/config
@@ -1 +1,2 @@
+CONFIG_IO_URING=y
 CONFIG_LEGACY_TIOCSTI=y
diff --git a/tools/testing/selftests/tty/tty_io_uring_test.c b/tools/testing/selftests/tty/tty_io_uring_test.c
new file mode 100644
index 000000000000..c816cafae8f6
--- /dev/null
+++ b/tools/testing/selftests/tty/tty_io_uring_test.c
@@ -0,0 +1,258 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * io_uring issues a read or write to a blocking tty inline once poll
+ * reports the tty ready. The inline attempt must not sleep in
+ * io_uring_enter(), even when the request can't complete at once.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/io_uring.h>
+#include <signal.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <termios.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define WRITE_SIZE (64 * 1024)
+
+struct uring {
+	int fd;
+	unsigned int *sq_tail, *sq_mask, *sq_array;
+	unsigned int *cq_head, *cq_tail, *cq_mask;
+	struct io_uring_sqe *sqes;
+	struct io_uring_cqe *cqes;
+};
+
+static int uring_setup(struct uring *r)
+{
+	struct io_uring_params p = {};
+	void *sq, *cq;
+
+	r->fd = syscall(__NR_io_uring_setup, 4, &p);
+	if (r->fd < 0)
+		return -errno;
+
+	sq = mmap(NULL, p.sq_off.array + p.sq_entries * sizeof(unsigned int),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_SQ_RING);
+	cq = mmap(NULL, p.cq_off.cqes + p.cq_entries * sizeof(struct io_uring_cqe),
+		  PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		  IORING_OFF_CQ_RING);
+	r->sqes = mmap(NULL, p.sq_entries * sizeof(struct io_uring_sqe),
+		       PROT_READ | PROT_WRITE, MAP_SHARED | MAP_POPULATE, r->fd,
+		       IORING_OFF_SQES);
+	if (sq == MAP_FAILED || cq == MAP_FAILED || r->sqes == MAP_FAILED)
+		return -ENOMEM;
+
+	r->sq_tail = sq + p.sq_off.tail;
+	r->sq_mask = sq + p.sq_off.ring_mask;
+	r->sq_array = sq + p.sq_off.array;
+	r->cq_head = cq + p.cq_off.head;
+	r->cq_tail = cq + p.cq_off.tail;
+	r->cq_mask = cq + p.cq_off.ring_mask;
+	r->cqes = cq + p.cq_off.cqes;
+	return 0;
+}
+
+static void uring_queue(struct uring *r, int op, int fd, void *buf,
+			unsigned int len)
+{
+	unsigned int tail = *r->sq_tail, idx = tail & *r->sq_mask;
+	struct io_uring_sqe *sqe = &r->sqes[idx];
+
+	memset(sqe, 0, sizeof(*sqe));
+	sqe->opcode = op;
+	sqe->fd = fd;
+	sqe->addr = (unsigned long)buf;
+	sqe->len = len;
+	sqe->off = -1;
+	r->sq_array[idx] = idx;
+	__atomic_store_n(r->sq_tail, tail + 1, __ATOMIC_RELEASE);
+}
+
+static bool uring_reap(struct uring *r, int *res)
+{
+	unsigned int head = *r->cq_head;
+
+	if (head == __atomic_load_n(r->cq_tail, __ATOMIC_ACQUIRE))
+		return false;
+	*res = r->cqes[head & *r->cq_mask].res;
+	__atomic_store_n(r->cq_head, head + 1, __ATOMIC_RELEASE);
+	return true;
+}
+
+static double now(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec + ts.tv_nsec / 1e9;
+}
+
+static void on_alarm(int sig)
+{
+}
+
+/*
+ * Submit the queued request without waiting for it. A kernel that sleeps
+ * in the tty would block here forever, so a SIGALRM interrupts the sleep
+ * after two seconds.
+ */
+static double uring_submit_timed(struct uring *r)
+{
+	struct sigaction sa = { .sa_handler = on_alarm };
+	double start, elapsed;
+	int ret;
+
+	sigaction(SIGALRM, &sa, NULL);
+	alarm(2);
+	start = now();
+	ret = syscall(__NR_io_uring_enter, r->fd, 1, 0, 0, NULL, 0);
+	elapsed = now() - start;
+	alarm(0);
+	return ret == 1 ? elapsed : -1;
+}
+
+FIXTURE(pty) {
+	int master;
+	int slave;
+	struct uring ring;
+	char buf[WRITE_SIZE];
+};
+
+FIXTURE_SETUP(pty)
+{
+	struct termios t;
+	int ret;
+
+	self->master = posix_openpt(O_RDWR | O_NOCTTY);
+	ASSERT_GE(self->master, 0);
+	ASSERT_EQ(grantpt(self->master), 0);
+	ASSERT_EQ(unlockpt(self->master), 0);
+	self->slave = open(ptsname(self->master), O_RDWR | O_NOCTTY);
+	ASSERT_GE(self->slave, 0);
+
+	ASSERT_EQ(tcgetattr(self->slave, &t), 0);
+	cfmakeraw(&t);
+	ASSERT_EQ(tcsetattr(self->slave, TCSANOW, &t), 0);
+
+	memset(self->buf, 'x', sizeof(self->buf));
+
+	ret = uring_setup(&self->ring);
+	if (ret == -ENOSYS || ret == -EPERM)
+		SKIP(return, "io_uring is not available");
+	ASSERT_EQ(ret, 0);
+}
+
+FIXTURE_TEARDOWN(pty)
+{
+	close(self->ring.fd);
+	close(self->slave);
+	close(self->master);
+}
+
+/* Drain the master until the request completes, for up to five seconds. */
+static bool drain_until_complete(int master, struct uring *r, int *res)
+{
+	static char sink[WRITE_SIZE];
+	double start = now();
+
+	fcntl(master, F_SETFL, O_NONBLOCK);
+	while (now() - start < 5) {
+		if (read(master, sink, sizeof(sink)) < 0 && errno != EAGAIN)
+			return false;
+		syscall(__NR_io_uring_enter, r->fd, 0, 0, IORING_ENTER_GETEVENTS,
+			NULL, 0);
+		if (uring_reap(r, res))
+			return true;
+		usleep(10000);
+	}
+	return false;
+}
+
+/* The write is larger than the room in the pty and the master isn't read. */
+TEST_F(pty, write_larger_than_room)
+{
+	double elapsed;
+	int res;
+
+	uring_queue(&self->ring, IORING_OP_WRITE, self->slave, self->buf,
+		    WRITE_SIZE);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_GT(res, 0);
+	EXPECT_LE(res, WRITE_SIZE);
+}
+
+/* Without room, the write waits for the master to be read. */
+TEST_F(pty, write_without_room)
+{
+	double elapsed;
+	int nb, res;
+
+	nb = open(ptsname(self->master), O_RDWR | O_NOCTTY | O_NONBLOCK);
+	ASSERT_GE(nb, 0);
+	/*
+	 * The tty flip buffer work moves written data to the master after
+	 * write() returns. That frees room in the pty a moment later, and the
+	 * io_uring write below would then complete at once. Refill the pty
+	 * after a pause until a 1 byte write fails with EAGAIN.
+	 */
+	do {
+		while (write(nb, self->buf, sizeof(self->buf)) > 0)
+			;
+		ASSERT_EQ(errno, EAGAIN);
+		usleep(100000);
+	} while (write(nb, self->buf, 1) > 0);
+	ASSERT_EQ(errno, EAGAIN);
+	close(nb);
+
+	uring_queue(&self->ring, IORING_OP_WRITE, self->slave, self->buf, 16);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+	EXPECT_FALSE(uring_reap(&self->ring, &res));
+
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_EQ(res, 16);
+}
+
+/*
+ * With VTIME set, poll reports input after one byte, while a blocking read
+ * waits for VMIN bytes until the inter-byte timer expires.
+ */
+TEST_F(pty, read_with_vmin_and_vtime)
+{
+	struct termios t;
+	double elapsed;
+	int res;
+
+	ASSERT_EQ(tcgetattr(self->slave, &t), 0);
+	t.c_cc[VMIN] = 4;
+	t.c_cc[VTIME] = 20;
+	ASSERT_EQ(tcsetattr(self->slave, TCSANOW, &t), 0);
+	ASSERT_EQ(write(self->master, "a", 1), 1);
+	usleep(100000);
+
+	uring_queue(&self->ring, IORING_OP_READ, self->slave, self->buf, 4);
+	elapsed = uring_submit_timed(&self->ring);
+	ASSERT_GE(elapsed, 0);
+	EXPECT_LT(elapsed, 1);
+
+	ASSERT_EQ(write(self->master, "bcd", 3), 3);
+	ASSERT_TRUE(drain_until_complete(self->master, &self->ring, &res));
+	EXPECT_GT(res, 0);
+	EXPECT_LE(res, 4);
+}
+
+TEST_HARNESS_MAIN

-- 
2.55.0

