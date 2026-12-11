Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008260;
	b=jLkXaWcVWqqFKHnHWcebRHjxaWvtYoy/iKH/ijDYoJmp0AYjR1U0syL5Ez/1ft/bZ7qr
	 CzUfm3p6uowiN0lpDMGcf+K+hHf1M+llMmNojUCRp0p43c9CDVXhSyUQx5UVGW04uUcwG
	 MFOSHrzgLJElc+BmojvTD1OrhKGa4+eFsXkvuKGhzQuYfXCLYz+EPCKLpOgu7E62Fm6wX
	 B+0T1ck6LtT/lCV8BIMltv8ZrYuMmUqILlBPlNFAS770UXMAfTCAHOxSpsgNtw/52Lc+2
	 /SKqmsgx9ooLX0os688SeX+29U8pHnZZHgxABNq0bGSpBt8TARLZasEjq7mRKI1owxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008260;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=uXCh7JnUe12RaLqmeLl3gFVDrl/FOK/aFG9xBsaiZrs=;
	b=gV2GQvP7qRPdw1fC8bvtvalcYtVxJawIgAwImEjqRBu4ueXKkYGfrVcjSqPHEERoOhNn
	 cSjLXhiT61K+qJ0jcC+XGV1yETJ3aUR70ti2cj9/Y2soGRMVDjpw4AW8nVLrKxBnitzYC
	 5VdR6D+Z0mKeWuOgQQu54VUnkF4MY2R1ZrKhG7FJIV0Ih2ToFq1b7H/btE0e72gZMar0I
	 0t4q6jTen1gDYFzx47TusL+XD0c+XFEq6ljB6zpUnYJ/igNPD5R1BnJ6OjmLF/2YPl1rN
	 spjpE/RIFYqhuYZMmO2g+vPMdRe8vDhRax6daFi2psTAI7l8Iz/daJ6S+rGwxZfB00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrgIApd8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E5606A31A;
	Fri, 11 Dec 2026 16:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrgIApd8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626731F01562;
	Fri, 11 Dec 2026 16:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008260;
	bh=uXCh7JnUe12RaLqmeLl3gFVDrl/FOK/aFG9xBsaiZrs=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=RrgIApd8eL/ExAhrp5endBDLaV+pW1TqxcIF9GRxESPJTfepEA3uDzd04USyKce3Z
	 OoidI8C3u3s9YPsHwog/dXQxdvR9aBqdeXkAB//FKpb1jDddNWVQj1bxzNBKkJjir2
	 w2R0six72qfuT9tFVPSqGIpyf7OZSbXXFxN1BOceigPxRhKpjiOk5lY/6TvzV6/tgG
	 bTxRF3+ttXElG+CIe36GnzhRw5FQo3D1h+beXKW1itaAjcUc0MPwvz9nF5kXX106rA
	 NQ6B7qLIfI6a+VX8Nd8CsaahW8XaHTmp0n47pr8uJhGuk10hOV4RkDjCUI4Dcseoi4
	 Vqryb22QzA+PQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59BA1391B056;
	Fri, 11 Dec 2026 16:57:40 +0000 (UTC)
Subject: Re: [GIT PULL] TTY/Serial driver fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <axwZ0omCWbVit01s@kroah.com>
References: <axwZ0omCWbVit01s@kroah.com>
X-PR-Tracked-List-Id: <linux-serial.vger.kernel.org>
X-PR-Tracked-Message-Id: <axwZ0omCWbVit01s@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.4-rc7
X-PR-Tracked-Commit-Id: 9af3fc0f7ea64aeb53e17959d3249c6ff5ce6cfc
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 609b219015c0351c774ad3057ea26766a0ae0315
Message-Id: <179700825883.812748.18154647050441570453.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:57:38 +0000
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Jiri Slaby <jslaby@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 16:42:10 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/609b219015c0351c774ad3057ea26766a0ae0315

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
