Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318297;
	b=mLQ+Gs+EeLrGMrc5RS+241+7ta3BZQmzpPmmZMMCYhD6QExUFSTPVg1SvvIkclPcDf5f
	 h7W7NgpPpGr7hDgc+TwgNanPBk3nve4Dd3FG29j7NBzlubeDWazRaNkcoWqhTRKdQJ+oC
	 /saYme5pI0UU3Ldmb+vqzSL6TrsdAa10hJ7JQiyfBiBr6X0jnMyvJaIA/T93oWF0N0G9f
	 zJJAFqEQkdxlS8nGdCdq2iMe2zTkpzOwEWG/GBABz39bPeXnJ4MWGWIvLXIIg+hInfP8L
	 bVppkW9qJ4BUc7LytRjDrfcKYU0485j8G4UFiduUWeipAX2UN4Erh7PrMyROcNAcKXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
	b=FLPTZbS+M2jUzxQmk5/ZyU97oWy64ALuFhyI3fVK7dK6i2ZC3mcxMkCZ69DpXR4tvSMM
	 aFAuXSc8I6sRrFIVuRMpTMJ5WY3jKivjiesBHtHa0q9/aZpY0D8tgCoxwQ/Qbbb+jOqEM
	 elNfI0I8QUsaHpzYbTCEOJNKJQLsF2g6VZKefcMIw6MqGLRZO36/x2qyhyXYuV4sZypn1
	 2mbcfELODAgWMTmABw76NMh9oXspPib4lYUhTtEj/uI3QkGjtLaZPZYKMJM7tyumV9Dfo
	 waTX1YW553V2fzY96ycK7g8K7+fQl7e2kFqjen0jull9lPQEp07fkNRyiMI4FzHlp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKAFtCuZ;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E8606A33D
	for <linux-serial@vger.kernel.org>; Thu,  3 Dec 2026 17:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3E8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gKAFtCuZ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f27b91so3703c88.1
        for <linux-serial@vger.kernel.org>; Thu, 03 Dec 2026 09:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318296; x=1796923096; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
        b=gKAFtCuZEW/1NeAZXj4/sWUl2rnfozDh4qkphvSikQygTV/A9p/J33HugyRmqKQfIP
         AXgBv98kdMqwtiEoLoKxjEYuGEnCA4HzOW/KGOZXcM5mhBqqd3ODWs8M2jK3yUAqlHZV
         3JXVFxO5nN6FcQTV22r2vN8le75P1yyiH0RKP9KGvde7AuCrD/pv+On58ug6idgEk6FL
         BO4THMOdOwe5cTrhJuHfVAxKrDATy0SdJ0ZQApSEK50yBdUeCBIU8B4XugRgLpCKeMwK
         mjmjFoBZBdmt0QywJwVF+L5tID229yA6zkM8aT1Eu4hCcyMZYQqiEGpyYwzzDmDsSHCH
         mmNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318296; x=1796923096;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5jiY+7w60m+nGldehBo4g96lLI9D0jR7Z2fa4eOnF7k=;
        b=KPyR3GzKNJA4w9XZ8lwANmQXLQojpTjLgJ9scUQoeV1lGBE1zKkFWacGcJQyfHpHfr
         kljF1SxSkEKuO+cvHxclG10EOUJc1PLTApTxh4xe+xkFVrbailJmObCm9DW1HsF9TcmV
         ld8Zhv083mkuNe4U0b6K51eIPDp3ESUyF380Rjj2Y/3KZWDogNgh31+bLOSKAVCXKuER
         rczDxnvkdI+Bc5Ey+awjGvGv84oJAhQYtIyUGAewaqx3smxf+MpHRAeKJTS7T5DK4gS+
         GaFKp/IZo6NJkekm022pzxNHhjh0xlKaHe7Q9FhPLzJ2vc9TTXD94WxDSL/B96kTVEBT
         tNAQ==
X-Forwarded-Encrypted: i=1; AL+hErHbHHui2mDwSR2FKg2hpPEJq9Qgzzt6QdX/XJmdu/fJ/8QyKlr2xMTBPmrsmstQQIoT7B/1B3eTpybikZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ztqbOkh2Sw0ZFtFwgK3FOECAlY88D1r/w5OC4p4vutNasKS+E
	lcvmxhKVwcXYul2SUebEzevx3A2rJW6P48tEJvUb1fnGXMsQat1+s9h4JEnxVl/dNWNRpbCem+I
	MATLHTK1FQw==
X-Received: from dldz8-n2.prod.google.com ([2002:a05:701b:4188:20b0:19b:2ad6:6374])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:e80a:b0:1b5:4b48:b9fb
 with SMTP id a92af1059eb24-1b5567c0ea6mr44789602c88.5.1796318295800; Thu, 03
 Dec 2026 09:18:15 -0800 (PST)
Date: Thu,  3 Dec 2026 09:17:29 -0800
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171729.442393-1-irogers@google.com>
Subject: [PATCH] tty: sysrq: Fix missing SYSRQ_ENABLE_DUMP mask on 'q' and 'd' keys
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-serial@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Both sysrq_show_timers_op ('q', show-all-timers) and sysrq_showlocks_op
('d', show-all-locks) are diagnostic dump operations, just like 'l',
'p', 't', 'w', 'm', and 'z', which all set SYSRQ_ENABLE_DUMP (0x8).

Because .enable_mask was omitted in sysrq_show_timers_op and
sysrq_showlocks_op, it defaulted to 0. When /proc/sys/kernel/sysrq is
configured with a bitmask (> 1) such as 0x8 (SYSRQ_ENABLE_DUMP),
sysrq_on_mask(0) evaluates (sysrq_enabled & 0) == 0, preventing 'q' and
'd' from working via SysRq key combinations unless all SysRq functions
are unconditionally enabled (sysrq == 1).

Found with Clang's require_explicit_initialization attribute on
struct sysrq_key_op.

Fixes: 88ad0bf68905 ("[PATCH] Add SysRq-Q to print timer_list debug info")
Fixes: de5097c2e73f ("[PATCH] mutex subsystem, more debugging code")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/tty/sysrq.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b496..068fea418af5 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -195,6 +195,7 @@ static const struct sysrq_key_op sysrq_show_timers_op = {
 	.handler	= sysrq_handle_show_timers,
 	.help_msg	= "show-all-timers(q)",
 	.action_msg	= "Show clockevent devices & pending hrtimers (no others)",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static void sysrq_handle_mountro(u8 key)
@@ -218,6 +219,7 @@ static const struct sysrq_key_op sysrq_showlocks_op = {
 	.handler	= sysrq_handle_showlocks,
 	.help_msg	= "show-all-locks(d)",
 	.action_msg	= "Show Locks Held",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 #else
 #define sysrq_showlocks_op (*(const struct sysrq_key_op *)NULL)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

