Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486239;
	b=sitd6fQUr44MC26FoKwAiDEVzIeJ8qoq+Y/VUW1hYEA0HV44ulcxrVrwe/9271ybec35
	 lVdwGtGccgMofhkEbeLW6v3jyDOa2LHqx/5mvktyhx7LDgbH5B+QDtCwuNA0pzLGt2mpo
	 oRpwW9o5nZH2AS7gu54jbztEohI2+ObPnLklz8kji9ZlCEgu5LIXtB1yhB0YA4X1CD/jG
	 VKevvS+eg4OH+NNhgrGgR8wF79yBvFC35AvDX1wOfm9L+pAL664KGArMz6Ifetl7Kaemv
	 s8tv1oG/qW1it/yHRZ6UPdo8m4zgCiMTeqJrUTWHMMMyz5cRtMK7n5UmBXKP7YzR1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486239;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=U8M/CVhSBhBTZJT188zzHfFi28PJQlPr6tPRNe7e3z8=;
	b=vT7OFwLrKFshdvPp0qsGc3aDeMAhn8jBJ+kWmsN7iaqz8YN+o7TnH/xijNCJQ+Ou6Z9i
	 rgbYiQeLfAwnMxu8EG3C57OUQJiPznRcdaqRKc8Obbpip19hB9DIhyHvOzrquJmEpdNpV
	 cg7nNR+kcxVoAI1TfmaQlM37O3zBnKn+rcUIobyf5IE4KSAO8Z0xiig7WakdzeP10mopl
	 +PoWMaecBYvsVq/lkC/T2zHNYqSvJHKPGQOrIMCRNGg2p95FfWn+auX3h1v70y1NA11Zg
	 AHtEGegSLjtEtyVBT9VT6ANHIAiA/KCVbyf4Tn1DpxMiIqEVhwoZ8vC/WfTJ32A8rJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3iqjpkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A944606A683;
	Mon, 28 Dec 2026 19:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3iqjpkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484171F000D9;
	Mon, 28 Dec 2026 19:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486239;
	bh=U8M/CVhSBhBTZJT188zzHfFi28PJQlPr6tPRNe7e3z8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Z3iqjpkPDErDtIaX0j+Z3dqGRctkQY8GzskaGTu5JaKXv1V3gWK1NfKNSLmOT+m9b
	 w6xCqhXDIkJNvolCCXihj5Dj8RNb09rKkLjSjlmaDyTUNWt0hWGfVc7PiUClq8Moib
	 xGim7iJd2FHPGBL2c1KpXFh1zisJxgFvZBa+HrM0fdAIg1Sb//CVF+PtpNuGS3cc6r
	 fZ7fENkOtMMUhh9tXbpXB3lVspcJabj5R7mbriiUKUC7d45YKHQGGJfoPZ7oH+YdPm
	 t549gMGkASK1f9+/lxh7shUVHJSe7HTIbSvo4f57Snu0IhDMljkdcvaELO1GS8b6Ix
	 qGOgEHIA8MBww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D8483931060;
	Mon, 28 Dec 2026 19:30:39 +0000 (UTC)
Subject: Re: [GIT PULL] TTY/Serial driver changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azJo6H6vYmw1nzN2@kroah.com>
References: <azJo6H6vYmw1nzN2@kroah.com>
X-PR-Tracked-List-Id: <linux-serial.vger.kernel.org>
X-PR-Tracked-Message-Id: <azJo6H6vYmw1nzN2@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.5-rc1
X-PR-Tracked-Commit-Id: c8b3ebc879ac946457c9c316eec02c249f79c07d
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2f51b68ea3e150874379de6d0090944d35049613
Message-Id: <179848623788.1943044.18171391563714812778.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:30:37 +0000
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

The pull request you sent on Mon, 28 Dec 2026 14:49:28 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tags/tty-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2f51b68ea3e150874379de6d0090944d35049613

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
