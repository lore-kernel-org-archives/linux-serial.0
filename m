Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266469;
	b=uhamoUj4BfdFFU38sNUaldRCoAV1mT55jXPGGZwvNEI4E2j6jAnxvH0m/IzkWkONLTAq
	 lq29apFs4aeNKO6JeAj5ijDVlyZzPWEHKyysX5T8+AqPlZUsNlGFgolVf/e4/ARKQc2Nw
	 jex08uVbKIQ77zjCyQqN6aeWd5rT9Dyzd97ebvs0Cl7mZA36TgrqpOhQIBKd8npBbVULm
	 y/P3HRui+V+8QHrgZsZ1Chf/h7GGestWrCu8E6rfWmvbL5LVD6k8N4osrqvpueXZELF0G
	 0FxxLLuYoBcoOA8+S992mj8EAgTFC3hlYuVINuy/+koN6QmJ9wDnvyZKodf0kFPs7QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266469;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uZOb/HX9fy/VbI5uJ0FxZhkE7FOkzXmEpVadiQ7Lmak=;
	b=qq+RklF9w5kjAJb8ADc1cUFnytu9SpjkUX4lF9L8+aFr5NgKcW5pdhKBcpWRBCm590Vk
	 9ZBJU2sxSqlYFcvwJSyiZPjvgY0hUUSyxCjSJPy8hum6vbaSqMbXMIx8vDFdMTqvE7UXF
	 NyUG76pD9hp54EhP/ux3u0SB2YA3aAKPD5GSwYtcXM5wMNUSr7dDitapECRgRkXowoSHm
	 TnMgunHf1MrAfE5Qgtbz9JP9hyHKXm4uWt1VQuMWYHgOlIy9T8AeyB7djB2+kBT1wP2lY
	 Z+kp53yMtuAazzUNSGeb1usunWi0LJCxDEtaenzaGWBHyWGA5vikxce7CBU/MwwqkaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEQGtqJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0100606A32F;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEQGtqJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A38A1F01566;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266469;
	bh=uZOb/HX9fy/VbI5uJ0FxZhkE7FOkzXmEpVadiQ7Lmak=;
	h=From:To:Cc:Subject:Date;
	b=aEQGtqJLNgR3kttjPiJ7xZV2RxbnCIDX0Gaus7o7tGZ9BoN8LdmaNYbfZoSQxHdNH
	 HFuUaNQU6VRvCPX4zV1jKRtFfdz9aAYmaZfl/kVAMpE1uBN31QXAenEHEiN7ZyrdXK
	 dp05su0kJqAcV7ypqizsx9BEBboaMx0/TJHFXBsvFsTWdDoE5SBQx47W7TnOOwxKZk
	 cUkHygWgsFGfH7nO875UeCSkRbx0hP/xWy4j3ML4vxXp55ooLqL5x4+kK0JfXVc7I9
	 CALadMhIuTRaHDq2wsrbfvlw4xHBg10zIgxdL5H/IE6q39tXWoGy15IhwnnmMUV9Wd
	 nPMxCkSsbDvHA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd96o-0000000Brqs-3R4Q;
	Mon, 14 Dec 2026 17:41:06 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tty: tty_port: release ldisc before shutting down port on close
Date: Mon, 14 Dec 2026 17:38:39 +0100
Message-ID: <20261214163841.2828495-1-johan@kernel.org>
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

This series addresses a long-standing known (sort of) issue with line
disciplines calling back into a TTY driver after its ports have been
shut down. This has been worked around in serial core by checking if the
transmit buffer is still allocated, but every other TTY driver is still
exposed to the race and people are now hitting this when fuzzing. [1]

Included is also a related fix for a similarly long-standing port count
imbalance when hanging up a port that is used as a console which was
flagged by an LLM.

Johan


[1] https://lore.kernel.org/20261130114616.31927-1-25031212351@stu.xidian.edu.cn


Johan Hovold (2):
  tty: tty_port: release ldisc before shutting down port on close
  tty: tty_port: fix console hangup with blocked open

 drivers/tty/amiserial.c          |  8 +++++++
 drivers/tty/serial/serial_core.c |  9 ++++++++
 drivers/tty/tty_io.c             | 10 +++++++--
 drivers/tty/tty_port.c           | 36 ++++++++++++++++++++++++--------
 drivers/usb/serial/usb-serial.c  | 10 +++++++++
 include/linux/tty_driver.h       |  8 +++++++
 include/linux/tty_port.h         |  1 +
 7 files changed, 71 insertions(+), 11 deletions(-)

-- 
2.56.1

