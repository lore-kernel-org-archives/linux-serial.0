Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387957;
	b=1tVovMmv4GpLY85Pi6fR6F/6tFPV0DLRrLWJ2h5WC3rrnd6HP6l9ULBwDWRoLRR5OU15
	 FavIOpn2M1mIxWPYkisjMT2Hhp5/uxDJRpGJtwX/T8qto8v/mbTpdZ2e7KgiMefaioBn5
	 Nd9BCps9ur2EZuIiff6PNNNo5WfLzIWVwAnnCcCsAvxZFfrkytHe/ha+ZihxA05r0HGTT
	 YcJnv3At7ErkgOVJe8QXDdPo/QTvVAf2W9yQTT8d0b8RuN7bWknsu5nBjAqYEdxu+z9xi
	 toIRZGzkvF9Q+J+Drmrc1F3wDIyNx9AO7+efknoaTPetOKB8Qlz6doIxT4k0a9WvWrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387957;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=zgkYTRtOqmiKnh05/kKtKot9b9nNbShUUtq3rRLh/rM=;
	b=BhoyEUK3h3YcvH0vVB6W2GBTs5XkuLiEKYMzl6evzoaIoX4fzYFrn7QvEF3WfSLb+zm9
	 QSC0GFCNHiySNSPd0Q+TEiarCmD3VsUv3J+kDwJwuGv+xsS83cQZZwKRte02chYsRVwma
	 7u1kxPH4gCFXwwMgTEgPSpa49IXNMb0D8y2AdKGJY/TjBSn9xGM00TUFlrK3tKtU4gtxg
	 G/n/7Xpc5bW26er6WJ/ShkI4eoUFAbYn6S2H0hFZBHt4FXd6Xf9lZii22VRyQvP0WYd0y
	 tRlQXw+kFZ1USBp6xXWQuAIDeylxLnfwpI0oB4n3Jr76qWsffpp6JhWhsdT69/31HYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mdg2pO2S;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B3A606A32D;
	Fri,  4 Dec 2026 12:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B3A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mdg2pO2S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387956; x=1827923956;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zgkYTRtOqmiKnh05/kKtKot9b9nNbShUUtq3rRLh/rM=;
  b=Mdg2pO2SuFmrSJrHROv5mSUhM6FPP/Z/G4UQ7sb6WQw36X0D3G9LRZ7A
   80v2BbINPrgprjFM+UbWn7KPVx1PJQ3vwvtFsiYnhotDEZLvrsD9kMspM
   gHalxCjfAcVbnGmdBSU364kNaGxDPFI4DfNTdz0YtCsHoU+s4QLGaDG3m
   L56nOrJ4wBgZ6BN3JT1x60ysYZBvC40gnXn+NHMGeh8wpiR0410LKyQtB
   qdszkEhyHPx4+2LgvgfjfbKFKGRlaBMCLKIAnRbkFg2QnALk5LW8770Vc
   N73fLZyCXTxRtTE56zA/9FsC/3MpWypvi60CW83C7rjNmKf+0p3K4/DhZ
   g==;
X-CSE-ConnectionGUID: jmHbVgVuR/mSp5kFpJxWPQ==
X-CSE-MsgGUID: 2Yx6JtYETQefBVgW2daCzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5271274"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5271274"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:24:51 -0800
X-CSE-ConnectionGUID: 1N8EZNzyRbC7Y89/GJ+fig==
X-CSE-MsgGUID: jrOe5+rISIKqwClaOVKZqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13868974"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:24:46 -0800
Date: Fri, 4 Dec 2026 14:24:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: micas-opensource <zjianan156@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, jirislaby@kernel.org,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	Philo Shao <philo@micasnetworks.com>
Subject: Re: tty/8250: Deactivate the HSUART DMA for the DNV CPU
Message-ID: <axKxDJ4znlUMQKg5@ashevche-desk.local>
References: <20250625031409.2404219-1-opensource@ruijie.com.cn>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20250625031409.2404219-1-opensource@ruijie.com.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Jun 24, 2025 at 10:14:09PM -0500, micas-opensource wrote:
> 
> Intel DNV CPU reports an error, indicating that there is a possibility of
> abnormal serial port functionality and the CPU may hang. 
> The HSUART DMA will be deactivated for the DNV CPU.

Should be addressed by
b1b4efea05a5 ("serial: 8250_mid: Disable DMA for selected platforms")

-- 
With Best Regards,
Andy Shevchenko


