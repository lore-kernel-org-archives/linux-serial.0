Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152838;
	b=J2ukNraFpfVnXe8cxQwoGk3FQ8Lsuts+Z2b+9Wf4AnHoGXZCOqfttqSXxGpnYnoPG1tn
	 4FFSPqAUicwEfl83Sa4NwZYp/T8ErRK6AnRz/oE4QAoQ124FcvUFqmZM/RGpJQitgyKoc
	 HuI0qyLN5dDbbkgaCcAZe6dg6dM1/i0vgLAxeCCcbW48n5nl7T1CzJoHeYWhC2zHzQvJ5
	 tTyK2iRjZPQ/Zi2TJ+hhif/oIiB+RWk9wueDWc2tTVaE0VAD14Kf27iQfl6vISfMvJXl1
	 Ysllx65sGdMz8yyDbHeobaqo78XHvjiIL5PGl3bVp+BRYHA3tFpJn/TsoGmOiK/1APA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/AFwk9snDWzp6d1m0HvWBcxoOfsNtO9HDqfZZfkyzA=;
	b=TB3TbzRvsZSLIFiea7gsIexT2cjihwGo0582XaZ1De3gXKJK6xKzcwxJdPbxKQayNLPS
	 gDVmcvPZVvSdoenybA6nUaC08IT19zVsXc+yjuwnGPGXWysZ5/TfqgiV2zgn0HBT1eN/v
	 1HSytbG4LL/lvD0+GYfjvEu9nt1ooBjvhVB2icKe6/QzY295jVTClCqIb24u2qMTI7IHm
	 cr8bK8/kcM+UyQ/Nm2eV4GrsqqyLwNB2k3CT1LtJejl9oluH+Hxg4p5CU0l4Lx779/sNj
	 xJAYRfvRKIFfIX73la2WK1TpXrrUNjIMkF8DiRm3jexu090hguqVoSoZN0UFyvpUG5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgzrfcEy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD295606A31A;
	Tue,  1 Dec 2026 19:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgzrfcEy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152838;
	b=oqbZbcJvOgNKN6/o64NNLh1ZNZvll+lhXEaiyQvwi2Juwd9nbBIMjhsb2BXXgB7o0nzp
	 +WSo6taXIMNpYXiM+nCi4bErioxAvUK2odlUJZMSMSvH7ZsPIqhAdWE9VKUcT318nWGuc
	 P+NG/4wgDGEDrNM07W+I0YgcZxlvfn560Z5AAQ+qg516mJ4sLKDNi1EwGZw8L1wYcJimh
	 /hQ+rmXBsHmM6E8fSys3Jb0QsrFGwLUY3jVtCUZom6d6wPmvQm+q7uWDvpD09BIh6aNz6
	 UWfD6DlZudgIlYu9wMVWE4Bwrh+rwWFg6fsyoDo8iguvsh3GBiIVP/m2mAtPCj+GrQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152838;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/AFwk9snDWzp6d1m0HvWBcxoOfsNtO9HDqfZZfkyzA=;
	b=owBS+qV1z8Kh8QQKtkOfpnPHEE4R7ZTCShH0UhJuPSCmoiW4F0u2VIAg8Q4bi5PKyJdM
	 2hWgK75595IQ4OjR9RmXdOF4ZWEh0modR5w6KXuR8l8/uILD7WVG/S/jTAb1kGwFjYg6S
	 GqN5JQed2MnvWZBtutVJFElHs6HvzahOWgGoHkxCEyTE/RlGjdWNpzFXqDgRBXlNXbTFt
	 2UBaVitmiD+EEthYDUOOrtN0LaKzmtiY+/MPeWaUGe7puYe+ekuAnRiP8d2h/PbDht07Z
	 CobRagi3aYdS1A+OY8+5rzYPPVdqcBR2L5zWY8iImX+xwjwaayyGArmuMlqkIJzjDpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3153A1F000C1;
	Tue,  1 Dec 2026 19:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152838;
	bh=d/AFwk9snDWzp6d1m0HvWBcxoOfsNtO9HDqfZZfkyzA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BgzrfcEyuWtnrAdiYJiAlGJUe6fhCVORONi8NQlYE0t9M1iHoX44q1AyBwlcLinjh
	 HwtuPv2ezRThGvoSEPhR7bdSlHDFSOzVgCkJqqurOzzL/nkl7TB/CdTZvdgPcNL9yj
	 fUSSVVjsyI2nbYQbINkLTjsdSKp2lCsEBQCTqFFLt9vqPztGJJSEq7rZ3kuMXCQG+y
	 yO5Ql6hgmWomR1dyPlan3QgqH0v410mHz617QBJpZDol2iNPPxcLsw7q3AcBcl+fIA
	 eO8wjsWfmYo9NYLETrXrrUoh/lHDVzGukylzORWtWjOnJ+DXG6XmA+pHA114RrUkEu
	 efmptwUQlZbYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B45DC4EFC1;
	Tue,  1 Dec 2026 19:20:27 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:20:24 +0400
Subject: [PATCH 1/2] serial: lantiq: release the memory region in
 release_port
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
Message-Id: <20261201-s2p-lpr-tty-v1-1-599ae5139f12@mbzuai.ac.ae>
References: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
To: Jiri Slaby <jirislaby@kernel.org>, John Crispin <john@phrozen.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152826; l=1333;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=jDGfH2gsN3TgKTPNN9qpJp3oOOIrqnz7ZxFu2gs0BfA=;
 b=WKPoYjAEhuMLZMNImF7/FvbgEpotWvqmmCiDhk0GwfxVhMVQLInzSg0RAYyjBUAwU3mdOJ6cw
 7e/7ex/Bo2jDwxMKOx2dWGto3LHtBCnkG+ob9pWNacbnC/HOEZDeGtG
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

lqasc_request_port() requests the memory region with
devm_request_mem_region(), but lqasc_release_port() only unmaps the
registers. After TIOCSERCONFIG, which calls release_port and then
config_port, the region is still busy and lqasc_request_port() fails.
lqasc_config_port() ignores the error, and lqasc_startup() then
accesses the registers through a NULL membase.

Release the region in lqasc_release_port().

Fixes: 2f0fc4159a6a ("SERIAL: Lantiq: Add driver for MIPS Lantiq SOCs.")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/lantiq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/lantiq.c b/drivers/tty/serial/lantiq.c
index fc75476c0935..37f74ecae937 100644
--- a/drivers/tty/serial/lantiq.c
+++ b/drivers/tty/serial/lantiq.c
@@ -498,11 +498,17 @@ static void
 lqasc_release_port(struct uart_port *port)
 {
 	struct platform_device *pdev = to_platform_device(port->dev);
+	struct resource *res;
 
 	if (port->flags & UPF_IOREMAP) {
 		devm_iounmap(&pdev->dev, port->membase);
 		port->membase = NULL;
 	}
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (res)
+		devm_release_mem_region(&pdev->dev, res->start,
+					resource_size(res));
 }
 
 static int

-- 
Git-157)


