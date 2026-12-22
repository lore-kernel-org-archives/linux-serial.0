Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944253;
	b=dhyn/ZrSYBo5ZFkMT1sNLOktjdnC7QrJ6AwSXMfTcZzpeOkdJmiE8qRCWrJ+5CYWoHFf
	 VXCW6D7eIjiw//DeUpzIZn9Apttx29JOKpq5w2M3Nmj9N2FFcJznfdWZJB959JvB9IaWw
	 kQGJ7xdu26wdTBUOWz5X1lhCVavhFwvtTADDZW++WAcokNb2fIu1lZ776qN7ZCIsyzcUj
	 F/UKZxHbxRfvHeBONoPMTSKRvQGsvKUv3QS1u/dHkOW7uXsQJUGuCC2EiYPtmZ30WZq4S
	 HloZGbdKsQ5ax2F4DWEYfPqTtUb126gxrNNy9AdsRBrVckBMijbcHPlRaCnOaLlKysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
	b=M6JiZ37rW+UoqnvZY6Son1oxa9ZUN90c8tN4vEswjK4TatGCKuvm3eFgQ81zF920ShQY
	 83P5u/lP6L7Q+Ap4rljiahV4Pcyn5mg3fTta0HhZ9w8GbubybmUpaNCokoD3CkSkjT3Mh
	 F4Gh2QGBUZKxpOuP6UdrTmiMZQrFPCshmfmtjh6NPmAAuXLIHZMvVyGvgSk+2HM1/mG8M
	 qWjxm1PE69WtxQzv1qljvHRfro+8SJKp7znTUPgItkJFYrlCMdv+8AJc3hNASfMH8oXzP
	 H0r1LgXWwk3y+yCrVu/LG04HjHi3QgniOdSfiTjUKx8q/kIZa5s1K+rL1g4+wN4MgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CD9606A334
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 12:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QBp3rQ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f22cb83019so411367b3a.0
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 04:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944252; x=1798549052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=l7QBp3rQ21iKubyJNibGbHcWW8r4/BFXZrpMQJ4axiUrhO25Euq/jU51MUhJXRdojd
         HxqunhbQBzbGt2lQ1UGDVMck+ezItoWEUQcpscUZDBm9QXytMgSi+ORckhlFEp0dx7C0
         LipXvA24UJDEVg8+eRt5mp46/wv27KMj+kFxqr3Vht4OWz9OdVIj7Dq3W0+MYb5mxAqE
         6c03AuPHMTjhVQV6bzr8I4x3MfXWd+lHN7sjYF7nq4u+7ZQbler2hOScqfgSKuPflZgH
         9yNcSyXiVXIjKdqKykp8nldNLsYn8DJKQhM820Vr6DwKrlXvaKVp/sdpx/e/bI34o6zi
         Pvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944252; x=1798549052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oQVP8oz4mHVap1FVvTmlHdhRjX5o0YPGDX+MKrE6Y4=;
        b=k9EGmM/HeRuyEzDR4Y0bRwRdRBubagULBQlLyY6FxxJ5OcVqrUe+IKQ/BEpo5dYzR3
         h/fKwh1EFEY6ET/pKdZ+/9nmjF/76cXDMc/fwEsqPeGoWVxX80Qn5WbgL7kYEwGMv0Tr
         j1EktTZtXtju1M073+YKQ2ZpzA+I5bJ/izi7HzDEBVcO+Ayr1KhFlD54ezj9h/F/T0VO
         E2uxwM0fRxGeeEsaoB1gMhLpo9oV9TIZe8lfxYK6UtWfOfl2qilxdmn2sB4JX6GkUTHl
         q39U8wYhKEQm9xW1E/FWZSogb5S6K3ul36xmD55sST1g20cOnJ8q46dwtF+kQzWKofQ1
         j8iQ==
X-Forwarded-Encrypted: i=1; AL+hErFlIxL6Na+PNaEB4ne/8ZZRqolDrE5PvcXpsF1DCUpomZKnz7DISPGC4D1mhZo0qLrvTxEzgZAYBLXfMFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyXpGk1GBNRXyBdXgoWTULT31CJwCvVvdBZPfAwPzKOiE7TNYe
	OdB630MoyvCKs5nikW/iYFGemFrj/3g5IFTzRr1wiTpAJgmFRrnkWAE=
X-Gm-Gg: AZFdTZd9xdB3zvCv378K5QAohZEwJqYttxKK14hTklNKHnJ+WO4TqVjBdbsCYNM4erT
	dh/SUC/7Tm+uvj7DJQI8X28BEZB9tpPYfuAAI/UutGP6ca3kyEth8YNkoSL3+/OiEikXAWQAnd9
	zmNklSm6cBVi+mf9M7sT+qDZFqYMvXwI6l/ATIUprtdRAiYBmJYrtOqyqMZRl6CWjZOVLaIu6Qe
	CBe0RgNqPeNQQr8TjBS++DejOuQ4gUpIDUdxfEkxUzqiWsOWJNERoJhu600vhHJZUKFi+IIT3t8
	nl7aU1AUf3I9MljnWoWJPba7/54kMSIHPSsesAmPXwIuaoORsIbRSu63QKfi9L0dbF5JTFzaB2p
	y8oCer28d+JLE7jTcjf87ycK/p1EkcjwSMxpb1hOIi9GJVxRxmMfNvWA4fJzL9wYk12i2ks9evs
	ASYxNf1KpySm4WnsdVsp8FTFW9NSwoBHPn+yS0DslyznXkpp47gh+0dY6ewVQjXhIBsXpaentRs
	3oviOm2rEUv3h+uq/wKKlBQI02wr8cgkOjpzMHQdfUHMKfmAEWbQEl+eLNR+kWtJFHqcWm8YfV2
	gOo6yh9O8Ui8e+w8Xw69PsERqQfuLMQz9AiHnYZPayLzX8uZ0wjw+bQZKdOUwrwsvlCZ8bmncxY
	oNm2RKtDoYbf8uXPGllA9slgG/w0KqUiOmtg=
X-Received: by 2002:a17:90b:2686:b0:3b9:8f72:7f03 with SMTP id 98e67ed59e1d1-3bbbbbc76e1mr1637190a91.56.1797944252090;
        Tue, 22 Dec 2026 04:57:32 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm16872084a91.16.2026.12.22.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:57:31 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: hvcs: check the tty_port_get() result in hvcs_get_by_index()
Date: Tue, 22 Dec 2026 20:57:26 +0800
Message-ID: <rc-900-20261210-vc-427-50f92d8d8a3a@gmail.com>
X-Mailer: git-send-email 2.50.1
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

hvcs_get_by_index() ignores the return value of tty_port_get(). An
hvcs_struct is unlinked from hvcs_structs only in hvcs_destruct_port(),
after its last port reference is gone, so an open that finds it in
that window takes no reference. hvcs_install() then uses the
hvcs_struct while hvcs_destruct_port() frees it, stores it in
tty->driver_data and later drops a reference it never took. Root can
hit this by removing a vty-server adapter (DLPAR or unbind) while
/dev/hvcsN with the same index is being opened.

Return the hvcs_struct only if tty_port_get() succeeded, so that
hvcs_install() fails with -ENODEV as it does for a missing adapter.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: powerpc64 (ppc64_defconfig), GCC 14.2, W=1, CONFIG_PPC64=y CONFIG_PPC_PSERIES=y CONFIG_HVC_CONSOLE=y CONFIG_HVCS=m (object only, no new warnings).
Not runtime-tested.
Trigger: an open of /dev/hvcsN racing the final tty_port_put() of the same hvcs_struct, e.g. root removing the vty-server adapter (DLPAR or unbind from hvcs); PowerVM LPARs hosting vty-server adapters only, narrow window, both sides normally need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/tty/hvc/hvcs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvcs.c b/drivers/tty/hvc/hvcs.c
index b94d59fa3627..43179072fb47 100644
--- a/drivers/tty/hvc/hvcs.c
+++ b/drivers/tty/hvc/hvcs.c
@@ -1037,16 +1037,21 @@ static int hvcs_enable_device(struct hvcs_struct *hvcsd, uint32_t unit_address,
 static struct hvcs_struct *hvcs_get_by_index(int index)
 {
 	struct hvcs_struct *hvcsd;
+	struct tty_port *port;
 	unsigned long flags;
 
 	spin_lock(&hvcs_structs_lock);
 	list_for_each_entry(hvcsd, &hvcs_structs, next) {
 		spin_lock_irqsave(&hvcsd->lock, flags);
 		if (hvcsd->index == index) {
-			tty_port_get(&hvcsd->port);
+			/*
+			 * hvcsd stays on hvcs_structs until hvcs_destruct_port(),
+			 * so its last reference may already be gone.
+			 */
+			port = tty_port_get(&hvcsd->port);
 			spin_unlock_irqrestore(&hvcsd->lock, flags);
 			spin_unlock(&hvcs_structs_lock);
-			return hvcsd;
+			return port ? hvcsd : NULL;
 		}
 		spin_unlock_irqrestore(&hvcsd->lock, flags);
 	}

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
