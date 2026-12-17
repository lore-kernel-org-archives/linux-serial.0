Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516244;
	b=k6E/SL5UF9IxsFSJw8thL3LsF+kwLYIRA7+B2kbwUMw7yL+bIuR/NIK0jJAnjTYZTgsj
	 XQQ5sN8okJfk5IJML7gdPiIdzBERlFv9xkOH/YuzLxfwt74fM6m/iIQ3OPaGUUy9CTMfc
	 OZc4dEDjf/hmneJEiEgq4ULPlwlbK/RZd/XqQhEkmQ6yMqvPKYezy4kxKYdLquU8be3NI
	 mqELNF71nU5KJvWt+wNhP0H7jKDdqYAuaD3dEUpc6tHnlReOC9LD0B24Hntz2SNPBdETf
	 CJk1kvU8cs33ikFs0QOxELvoyWmiATbv8a/X+U6q/JG2z1nypr5M4yhdyszwVfIXX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516244;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Kml/kO4+XRrlQspHHVzwm8iKQQ5j5+UKXhNBohwmJKY=;
	b=lbBbXyc5BmJBHewYB6hcwZi/fPX3141aJIGdyAVbAOTR7Cffq5Eb90x8fdfKesrvgCqV
	 sVvnu4L6X4jyqza1oEIY59RW4dr9DqWMDgF6F8za9MyIYvKeJCSSTshrEh1CWf24WK6z0
	 4LOxl1M7auxY8vx9pkDmTBJofhpONVzayrY7skbcrqEqrkrEAk8F+h6GcR41fIakoN8To
	 BaVuhZUeCGeIUYE4MFezsWq3CdaBBs9gwlDbGuq30bc/ven2JcmxFmTnBTLc0Yv0uS2/Y
	 2dv2YFiU3baPJfBWtuFInFuObVguvMmDozbJ3XbHq4LeweTnykdje0zMpZBiGmVtr2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="NeB/bW/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9792A606A323;
	Thu, 17 Dec 2026 14:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NeB/bW/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907081F00936;
	Thu, 17 Dec 2026 14:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797516244;
	bh=Kml/kO4+XRrlQspHHVzwm8iKQQ5j5+UKXhNBohwmJKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NeB/bW/jDTBxojzntARO4zF7tIDP9YGJyImBqNaCYZ4Al7IkCRG7SpJudBTBLSedK
	 cjT4lu7avJp1cbQmKkNDpk4NyQnFWI387uLKaSsEqjL0F17DcBatlTm/CzaRanrn3L
	 B678YE0HSgfWGPriKSRsHEeYAETSasfQpMukxXDE=
Date: Thu, 17 Dec 2026 15:01:30 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: =?utf-8?B?5byg5YW05pe6?= <26232339@qq.com>
Cc: linux-kernel <linux-kernel@vger.kernel.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial <linux-serial@vger.kernel.org>
Subject: Re: [PATCH] tty: vt: do not break ANSI control strings on 0x9B
 (8-bit CSI)
Message-ID: <2026121709-thespian-persuaded-3e58@gregkh>
References: <tencent_3188F7C2F1ECC60FA650DE0E427C8FECA906@qq.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_3188F7C2F1ECC60FA650DE0E427C8FECA906@qq.com>

On Thu, Dec 17, 2026 at 08:37:25PM +0800, 张兴旺 wrote:
> Hello,
> 

<snip>


Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- Your patch was attached, please place it inline so that it can be
  applied directly from the email message itself.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
