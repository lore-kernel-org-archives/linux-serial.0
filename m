Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679162;
	b=u6DSGpfvpnq47Ayru+t07yUPPIQVR6/lgdNPR1hVLfqx9lnea5GRiZgzzSdpT9jfD657
	 LpzSDXnxckmrugnFMKhdjHeVteh6MUBBuCBV+WkUraT+D02l5WQEvbSXpYQ98v+M08VFB
	 mTioEKzPoeozDi20kEh24dVFeh06hUpYX+7SNH9x+CPjpOVtZl5XyUkhP5EIOIJLet82v
	 e1GQnLqMopYLFBelZG7+RfLgIMBibBlK6n+FE5fKpEua8rMssYLUqSLrNM1DIwQaIikWL
	 TzAgscxeZTVTQXQPAsXdaA1Y2JDK5z5xp0aFyowaDGUXNmkV9EmkbmRRuVPhnQgLyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
	b=IET/0tZOAdZfGDcHrohJCD9OHKt6oVPtXqwO699ttqe2PKI3PtfbNpIHD96ckWRe7RvU
	 EHc2JUg0RbCAq2si229TQ/t3PKWxs84PUevGT9m7md6/cF48QECEWDfSyv10nNbM8chi8
	 qlmTu2Fx/4yzguhp2CxGArGwkp4FcrO1bbjQckRBcnkLUVqdSxLkh3UGbXtrcWgp1MTBH
	 +tdXnJRwKf6/gfNLo9QRUso16r150YrJX2Z115Kw3ePS1mFJ93dQ4DXQX8AvR1FaFcBwK
	 LicZZdzT4JkxZkfleCL54yVXyDIVCHfkrlwPbnzZ8hOLhAvXbRWrPwrU997SjXlKsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3FC606A31C
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SRZ1D7U7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so5373510eec.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679161; x=1797283961; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=SRZ1D7U7eB700qg/8eWQyj5uMAxpqiLt7GjqS8Him9xc7HeUzAVKqcuhOxxqQXAQWh
         H+91JtafhwbcGU3boxrPByD+lkVRJNt0aTkaLfaYODQHjlBGay04M19COBZ6gvLQPLsC
         O5UBqLcrxjHcjcyFsBQzzYgMQjhUPxBx5Au1fdFr/JDNEbLCdfMIBx6gHuIGYzeBnILQ
         eHTxoo/fgla/hqQgMJBKYZAo7zKgT6EmG80u4pH1V5Z8hkTtVm7mIqNMgp7TX+7NCbIs
         tkn8K+MfUH8uxBkcGchXjuvlL1waXumTAWEvJYem70CaVtiushaEg2c1vPNOwnpRResb
         NDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679161; x=1797283961;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=klKmX9oRhio4iC1irGzRG5IvZHtU7TBbDSUlK03tJzk=;
        b=LdGUATQfp4VUkZD7UPBLIl/nRRlraf9sQsd4eec0U2LXgltlT4hfxziMqQuv4JRLME
         QnDN3K8skMjJB/3ukhVC0GqtZ1sIqGHBQQogNqkjU8mzw6RE1A0ajZv6oIfl9WAJPab8
         SQ8xP1UKr2shyww/MO9kk54mzHsdOf/fEfS/oAhHRoSLxbj36WgsVCA3Ue2Zd0Wv+udP
         nmG5gSReih36BIWCO6F+HplXL8s7dAvGz3ylLhSbtjos/raZmR3+jHv56AxTqfnXcUGU
         VMT2kaQIP/Q/iwqa8C0aDw3PwatIDCCpPgpXE7L139TYd1ewJnMgFx4Kcd20bl4B8u4z
         rc9Q==
X-Forwarded-Encrypted: i=1; AL+hErHz8dBqYR2rG9Ny9BoFKE+TXJTFSWUhhdnzU3QpAXVKxpZRzwb4tskkCiCc+h7lOaFud0PiKPfzl2pEbxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvbxO68Eabm223R7x2paQzBCJoYj8EzMm2VWbsYfCmkdNKZ5nx
	64kEWrtpaaWMD+HzuV4588fh3Ni4/iidkIPd0ZJneo5xcwiQoiPlIXPtLpXv+G7A2oQ=
X-Gm-Gg: AZFdTZfR9i2a38nTU3AOrw/plpSMIDYNerY2yvrg1KKFMPUaMmn5zGyze3tPf3MiHIH
	XAc/rBctVzX8YAXqoGKHV7PCJF8a+BJ6V2HHx5L8uasCWpjEnOpPCKmEEn78VZaMZMTKfZs32v8
	IBRY53ftH7pqCEN8SyakVY0qY0umMQSivoDiPX/tr4RSTPDpyQjWYibZVXS0gVTeLOQuP4BVbJs
	GKv1s7jctdUB9sga5b0dZe6owsYCViTd+o4vR9nvaz4+CVNAbWNRZCDYxZ9zwl3ENrZ7w8E5muw
	VqYQ3Hilw10mtZF/Xvje6mdrFYkMd6PiZ53N8pD5FtO8JLrPzj8dkW5jlkPBY9c/52EWY5rShb+
	gK7DRaZgGxXb2RcPD0xROX2UVoo9wY+yQPxutQPFZSzFH4NmZVE/90JLDSEeGgQ77ulSd2flnps
	/LzSQSAzw5iY/88y60aLw64rdQasbaX2f3UhVaK28mb+CI4JvVYoFkMLqqEYTYfQLbryZd+Fy5l
	09+fPAMNaOQfwSLw4iYbn/VzMY7Q04sBx5GHe3ZzRH3mJboidpk2a69hKpZCQAJamLfdvndDYQt
	ZBYuscVVqdNVhl7RIgbAgERQ2/JmPlenkCEE0MhYtq9zB8/rs5kQQzte36x/tvM+tOfyQY0Yjwb
	4VtudQGImUNRnJy6BZ1zjz+1blHe4rF40Vu7VwC6W0UXTZdJw0w==
X-Received: by 2002:a05:7300:d10a:b0:386:b896:319c with SMTP id 5a478bee46e88-387522101a7mr12443900eec.35.1796679160841;
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 07 Dec 2026 14:32:38 -0700
Message-Id: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOw6AIBAA0auYrSUBCki8irEAXHUt0AD+Qry7q
 OUrZjJEDIQRmipDwJ0iLb5A1BW4yfgRGfXFILlUQnLN/HIYSiyli9nBKW2V0MZxKMEacKDzm7X
 d77jZGV16D3DfD7norsduAAAA
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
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
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++----
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 195 ++++++++++--------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 ++++------
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   2 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 258 ++++++++++++++++++++++++
 17 files changed, 466 insertions(+), 244 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

