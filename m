Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438802;
	b=b6WpY7rVc5C9yiolvGEJC2VUKWcpls2X2vosr/klrFtG+ju28DOIeXrXIp30sp/bbyfm
	 V60SJD0ApxbVaC8aFNmRymiwRmsDKAHwdWEVtmeONwpXPxJrlq6dK6tCeURYO46LaLZVd
	 i5Yh9SLyzMiIA5Qdnn6lJV1jiqaeHmWu/nggRfv881BJHAGL4aDjunT+RZACeRHwh3CzC
	 YcZd+DLE1baY5GCe/NNhF2zZu4D+4RKLDP60hiGzYAS2UWBs48MarbXC+vo8ZR7+bvAqC
	 U2g7rPGFPLCxssSgKq1Zuiua6t92FoECXmZYraQDVqRDJwA7EIiZfJ/+erFPc1hcZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9JEVQU+w95q+dNZ21rw1z51T5byLzFg36OVdoZ25ua8=;
	b=kD6vNNvuzAaPgzv3JzDJK9IIz0cFHN2lr4eNaOVfnOe/MawJR3jnH9eCnFiajSnFgUla
	 aBzF/+bZGssDsD2WuI/JtJNVb9w3QWVp4TLnOcBQLKq3Btn9Gy+RWQOuXAoxOSHCtj7Ch
	 gd5GJh0FFvc5tHb+JwC7ErdBzoMWUM+gWZzw1ZabI/eUL4MdPCFQ5SyHp3FZCHfl2NTRw
	 jAPAXFQMSkAN1wxqCsxQiHmFDOQ0MdTEyXSRiDPOq0K6j8Ef4D22GBwGaemVcHCB1SC7i
	 O2cMoyFj35WWofSYgwvbTd/p8YAdZ1JYtNRWDfJV2IsaMZ2C0Rqgcrt/5u5s0KpTFww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNAN7bNj;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6B9606A320;
	Wed, 16 Dec 2026 16:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNAN7bNj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797438801; x=1828974801;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9JEVQU+w95q+dNZ21rw1z51T5byLzFg36OVdoZ25ua8=;
  b=lNAN7bNjg+vkPj3QRKjlluWrPZZzlMwS4/yOg7nEc8zB5TJWlc1YOLJb
   0YhCTpoW9cN/7q1TJDjrucaeKBKppTFVwVZsIk7oVpxi9BbLoCahhXi0t
   aB9dF0uqHN8ZImgXAqMCTDreOQHc1rywIy7J/Tw59XLnn/9hVUv+56frR
   bNQu2FnGFNbRHYlEbQunEjJnLnUXRtKXWle+gTg4+x/EXyTtvu/SRAg9k
   98vei6jb8BC34Jt4syYIAXfZPknzp+tHO9OhiLDsC4JpjUpkcN7T9O7UU
   wqkZYvEAacvIVrnLB1wYQkwsWQ9sVL1hnNHz4ZQ69NbmVSbTkER3PQR5W
   w==;
X-CSE-ConnectionGUID: KZuPLCkGSh6DebXLIGdFrw==
X-CSE-MsgGUID: /b73nSp7RN+MF7q9WLvOWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6468003"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6468003"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:33:21 -0800
X-CSE-ConnectionGUID: 5KqcdL9XTBudmQvuiZQv9w==
X-CSE-MsgGUID: JvPwxExqQWSBpwYjMM2BcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17629938"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:33:19 -0800
Date: Wed, 16 Dec 2026 18:33:17 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-serial@vger.kernel.org" <linux-serial@vger.kernel.org>
Subject: Re: [PATCH] serial: 8250_pxa: unprepare clock when UART properties
 fail
Message-ID: <ayK9TakuKPDhhiGO@ashevche-desk.local>
References: <vfl2Q3AtcJmufMZce4BbTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kKV_QJBbcVTunic=@proton.me>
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
In-Reply-To: <vfl2Q3AtcJmufMZce4BbTw1b1pe4RIJ6HfHimrghccmc6vBaZzph_exXbS2RfDO267J_-GTfOazEHbrcK00xta76Dv91kKV_QJBbcVTunic=@proton.me>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 01:47:08PM +0000, Minwoo Choi wrote:
> serial_pxa_probe() prepares the UART clock before reading port
> properties. If the IRQ provider is not ready, that read returns
> -EPROBE_DEFER directly and leaves the clock prepared. A later probe
> attempt can then add another prepare reference.
> 
> Use the existing clock cleanup label for this error. A KUnit test with
> an unresolved IRQ domain confirms the clock stays prepared before the
> change and is unprepared afterward.

> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: cc6628f07e0d ("serial: 8250_pxa: Switch to use uart_read_port_properties()")
> 

Same comments as per another patch you sent. Avoid sending bunch of them until you
settled with proper commit message style / wording / et cetera. It will reduce the
unneeded burden.

...

>  	if (ret)
> -		return ret;
> +		goto err_clk;

The better fix is to use devm_clk_get_prepared().

-- 
With Best Regards,
Andy Shevchenko


