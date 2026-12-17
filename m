Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533475;
	b=s88ExWrdRMeAJMX0Ob1g2I1eA6rzyug2AK58elUcI1YpS39u2Z7+FO+Sp5mcfKeNgIO3
	 3AX81iglm99TDMiMe8qtlTO8DUBCvPLs9S6mfEgE6n/opzbCIODUlPfczvaTUJWyiNfcV
	 rTAEZkETJsF4PQGIZwWgDYUd7kvwIK9DxVeFFNWEIkF2hgZzwV/TaNVbKw5PpgiPkHWSc
	 jHgwSX8RtA7OV52McqUuV+qnp06VmZhfUPTa0+85h6/B4kvPmGo3DaajO4GESrvV62rpT
	 mvjD4GgdjJE4ho//qQrOABjdbbmwTWE81pR9+O/ugrGvEH6329aY42k+3XYKe25yOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+MluGDyXCw6VOhNHYSljsAQl/rPpcFPxQwuQRZTOIps=;
	b=WXH3UoY10FVBBDN8S/7FHGSvW25xU5zfXfsqdyACTnGbe0pibS1g+N8ygLpV6jCDAwDg
	 WiRP1jcdFOWiP6oAMkN2EUF1jTxUdgdg1T2MkvCMELwdlLdoUNi9Xx/kWd6FJTqoVBSa7
	 ZLWJwJ76MUkKChjpTaMFn8DJopbz8UdOQGezRowUJjU0IeWKnWn61h7L7SQcOpmnwRvr9
	 UQfZc7aIzk7su42py7md44llwTeXw8Aw4yWwOtE1DznEPErERE7RvN2tm2VyITlRG9oYR
	 KCyNo6Q40aPjeYj4jeWt3WtiorCHGsiTwsmuiBkhnNJh2L8021qn8ud1zaYodlT1EdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+BUk6ET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E715606E16C;
	Thu, 17 Dec 2026 18:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+BUk6ET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8FA81F000E4;
	Thu, 17 Dec 2026 18:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533475;
	bh=+MluGDyXCw6VOhNHYSljsAQl/rPpcFPxQwuQRZTOIps=;
	h=From:To:Cc:Subject:Date;
	b=I+BUk6ETWWkkxxCPyLYEsBfilgegZ/XjfKjtfAWDTZCblH+FNeVuJkOEteCuinAbR
	 Sjc4ceaYCOQR3iKxHWbMrkX8IYt6tN9cIb4/CeUbXTe9UJdQXEZ1JW3RFsh0PkGPEq
	 8RRR4KQxKy/0zb8wS0wdeUbgrsim0+3vEc4IYduLo4KbBLieoMmAsFrHLnLGoL4GZQ
	 fJ2wZtM+3snUG71+eMo/qPZ42j/UEdpDxqFqjEarbFFYbW2QUkVjE2Yw1mJHGSSRj1
	 vZLgVlMNPnem6s+CdVkdVR5Revw6KYCmSQnJfFPiN5TZA46jhk/7ddvcF9lylLowb0
	 2L9UZcmjv804A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jingchang Lu <b35083@freescale.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 0/2] serial: Fix fsl_lpuart port lifetime and annotate 8250 hash_mutex helpers
Date: Thu, 17 Dec 2026 18:50:57 +0000
Message-ID: <20261217185111.3570567-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

These issues were reported by Sashiko / requested during review.

This two-patch v2 follow-up covers the remaining fsl_lpuart lifetime fix
from the earlier serial series together with the __must_hold(&hash_mutex)
annotation follow-up requested by Greg Kroah-Hartman on 8250.

v1 => v2:
 - Rebase onto latest linux-next and drop the already-applied patches
 - fsl_lpuart (patch 1): use scoped_guard(mutex, &lpuart_ports_lock) to
   serialise lpuart_ports[] publication/teardown across
   uart_add_one_port() and uart_remove_one_port()
 - 8250 (patch 2): new follow-up patch annotating serial_do_unlink() and
   serial_get_or_create_irq_info() with __must_hold(&hash_mutex) per
   Greg Kroah-Hartman

Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jingchang Lu <b35083@freescale.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org

Lee Jones (2):
  serial: fsl_lpuart: Serialise lpuart_ports[] lifetime across probe and
    remove
  serial: 8250: Annotate hash_mutex helpers with __must_hold()

 drivers/tty/serial/8250/8250_core.c |  2 ++
 drivers/tty/serial/fsl_lpuart.c     | 38 +++++++++++++++++++++--------
 2 files changed, 30 insertions(+), 10 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

