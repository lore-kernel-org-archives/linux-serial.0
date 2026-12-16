Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422981;
	b=p3fsp/gZBQW6rvpg9A5dVVbbnEdeU/hXhxYE45KbdclGc/BAZ7bg/8Zmz//bO6GFpdN1
	 7pOcxKsyx2rg9j0aKh6Q5Rsy7BuclDZoJY+RuxGsGCfkhWDqyXviuQlQtKI7aOya2C2Vs
	 h41QP0AdhW7ahmgQou77rmopysSWIZwPrf4yG3EdFP3KlCvdXGUR2eSomCtyZfo7YrBdz
	 UrOlHVlZQWFiAgPhBt++Nlx9/uFSTrRKqTGwA8dpfVMay4cYaqDassl8ilbaC/7AmK2+c
	 sCLOp9ifN1Qr5S5KVEoNGjrTuEQqPX1C9jk4HrqRsrjMw73m0P6vih4ho+khZuey4mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422981;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=bKiTAdss/J2Qk0uJVbH9Huo4c/Oml29ia7h+wV64O/8=;
	b=EfIdjCID93/swPYjNp6BKgfRWInNlc9B9Wo2NZQashaoO0wNQ/w2LPgZycOK5GYANr99
	 0MVO6NQfhzOf0CDB/AapYaaDgHhyIm/hB0lQ4prVUva4EvzQ3tvcd75bSatfOq2Pe294v
	 /4pN8AtnyrU7lZUMrPjm2XRyzs5/zjQfL/hqIOHrWWiRx/6Cvix9mLo4JQrG2bN3ehiO/
	 +BfyowO5Y065w8GvTKq5G38A4uboW1K6wfk3JErlDsqUDhHxzIW5se5X8altfdw1kw/3R
	 y9ZMxKzEjOVOdU4OqteOJ7LGyhGx0FXDNAVG6JuHc7NeuAEEn7zQ3nuDPLHQG5u8aXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oo25y3R4;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE13606A321;
	Wed, 16 Dec 2026 12:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE13606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oo25y3R4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=bK
	iTAdss/J2Qk0uJVbH9Huo4c/Oml29ia7h+wV64O/8=; b=oo25y3R4ofoSCzZIM7
	kx1tP6ZKvmM/L3rETWBcqk+ckQ7SErsSWTsGXnNE5vFASPu/slrVJzlO9Fn4QCX8
	zKfU9G69J84BOmLjcwF4itUSR7nsqo3XaZig+Hxr2NKXDWSfyRQF4WXC8Qez9nUl
	ihe4OB90B89gF/6Qv77Iu2qMw=
Received: from atx2 (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDnpDs7fyJrSwQ5MQ--.48211S2;
	Wed, 16 Dec 2026 20:08:37 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com,
	evers_chen@163.com
Subject: [BUG] kgdboc: Intermittent GDB connection failures with nokgdbroundup
Date: Wed, 16 Dec 2026 20:08:25 +0800
Message-ID: <20261216120825.1396323-1-evers_chen@163.com>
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
X-CM-TRANSID:PigvCgDnpDs7fyJrSwQ5MQ--.48211S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF47Aw4xXw1UCFW5XFW5ZFb_yoW8tFy5pF
	Z3Kr4Iyr1DJr4rXFy2kw4qgFZ8JFy8JFW7tF1DWFWFvas8CFW8u3s5tFy0qay7GrWvqa1S
	qFs0qr1rAF15AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pio5l5UUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7AVUXmsif0VVEQAA3U

Hi KGDB and serial maintainers,

I see intermittent GDB connection failures on unmodified Linux
7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
kgdboc. With nokgdbroundup, the outcome appears to depend on which
CPU handles the UART interrupt relative to the CPU entering KGDB.

Environment
-----------

QEMU 10.2.1, virt,aia=aplic-imsic, TCG, four RV64 CPUs, GDB 17.1.
CONFIG_SMP, CONFIG_KGDB, CONFIG_KGDB_KDB, CONFIG_KGDB_SERIAL_CONSOLE
and CONFIG_SERIAL_8250_CONSOLE are enabled. The host connects to the
guest's 8250 UART through a Unix socket.

Reproduction
------------

1. Boot with console=ttyS0 kgdboc=ttyS0,115200 nokgdbroundup.
2. Find the ttyS0 IRQ in /proc/interrupts. In the guest, with IRQ
   set to that number, run:

       echo 0 > /proc/irq/$IRQ/smp_affinity_list
       cat /proc/irq/$IRQ/effective_affinity_list
       taskset 2 sh -c 'echo g > /proc/sysrq-trigger'

3. Disconnect the serial client and attach GDB to the same UART:

       set architecture riscv:rv64
       set remotetimeout 3
       set debug remote on
       target remote /path/to/guest-serial.sock
       p/x $pc
       detach

4. Repeat with the IRQ on CPU1 and taskset mask 1 (CPU0).
   For controls, use the same CPU for both, or omit nokgdbroundup.

Results
-------

Four fresh boots per configuration, including the initial run.
A pass required a clean handshake, a successful PC read, detach
and a responsive guest shell.

    Roundup   IRQ CPU   SysRq CPU   Failures / boots
    disabled     0         1           3/4
    disabled     1         0           4/4
    disabled     0         0           0/4
    disabled     1         1           0/4
    enabled      0         1           0/4
    enabled      1         0           0/4

Some failing sessions showed unexpected characters during RSP
negotiation. Examples include a bad checksum and a timeout followed
by a register reply length mismatch (expected 264, got 288 bytes).

The comment above kgdb_do_roundup warns of interference from other
CPUs. The exact cause of the packet corruption is unconfirmed.
These tests deliberately disabled roundup or used normal roundup.
They did not simulate a CPU failing to respond to a roundup request.

Is this an expected limitation of nokgdbroundup? Would it help to
document the shared-console behavior and CPU affinity workaround,
or should kgdboc provide exclusive access to the receive path while
polling?

Thanks,
Xionggui Chen

