Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893066;
	b=r+UxX/4Qgvxvz1YBXuFsWwoLyD2pm7QlI/peWWthROJpW4Fe+tXaiV4jFl619SBWuMcP
	 G0EuVNwVNimEvZipGYtZ9W1Fr5lJ6k+37B7wU3kJvSQRSLZ9p75genEaJdTbk0TdcvKHV
	 YHKcdCezxiBFYi0WSojjKNtgOu8DEZurPHPZJRSi/lW+zwGl3egnA/xZGU7MFArgl/Czw
	 XmpRW6kGShrz2WXsgOb4Mz5dqVtVASzJt/T31WxaEZYJ3euw0x1RuJqIRbh00oJRc63Q3
	 8vYTdzbJgtRHwy7A841RbIjUPUMVuU/1kEu6UKaymvNTvUW5eORbU+2zTP6AcGoiNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2d0Fsl+0k0G3lq2aI5jzADjmEu9oDHbp8JAF2SR68aE=;
	b=duEe3OcXJm7Us/+Tu88beRlRc/0bMNs1g6qEBdFD06rdaXQVXo0SdvDQzWbt7noUehG0
	 177jd6ADqglIn2tt8tMh5Y+wdZ4DaS3eXf0+bX8fv32Rn+o9zil9noLWQuivza1vu3l8y
	 pe24yAVtT5zisrzPFWNUYICbCGXsttdhnh2vXlQpB2eB7HWqGjxDQqFXtodR6xcE4Rqq4
	 56A38Uz23P+joMMMkccTf8B4RJaoBVAJA6uB4JT+lCuLZ6Ojv/wKk2ctdFUGQ0ejKKDvj
	 9sF7mQtIYv1PB+otOxT7ss5QfuPo1QmmvjJskB6/f9O4sDdCNpQTQXlyDJYO2z+/oZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtLbEV8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EC5606A331
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtLbEV8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E29E1F00A11;
	Thu, 10 Dec 2026 08:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893066;
	bh=2d0Fsl+0k0G3lq2aI5jzADjmEu9oDHbp8JAF2SR68aE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WtLbEV8X7q2QpMQ904GMcJ4itVqR4Gktsp6wYr+/TUymuNtxiFn+SdW2Sr52nV8DT
	 Ud4Q06w8clBGnVU/ZB5rqlBgszJPGrPGeH57V3lc/IwNpUSNorC2r+NnmhBGxBomlE
	 lrkdcLy8HCAaRe44KEw7mTDaqgAdu7Ji3k+DSNkGoAD2iGfAd8aSaP1b1NXTfd86Tj
	 9z/RL/uZPGoax4ZGpXJ7w34wh+Ao9uPiQdVkT75H9U6AyqK2UYgSxsYctH83eD9w6l
	 gHAO/fHDkvD0tc1s/uT7IKO4dEnNvx9kP+IBFkdyaor+PnQrXQioiPnQ788RzUN3Wd
	 8akm8WOHw2sEA==
Message-ID: <sashiko-outbox-260596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] tty: support IOCB_NOWAIT for reads and writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:57:45 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 5, and 6: no issues found.
- Patch 2 ("tty: turn the line discipline read op into a read_iter"): 4
  potential issues (1 High, 3 Medium)
- Patch 3 ("tty: honor IOCB_NOWAIT like O_NONBLOCK on read and w..."): 6
  potential issues (6 Medium)
- Patch 4 ("tty: set FMODE_NOWAIT on tty files"): 5 potential issues (5
  Medium)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-tty=
-v2-0-7a3d24c4a141@kernel.dk
