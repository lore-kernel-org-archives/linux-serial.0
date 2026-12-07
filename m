Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670519;
	b=sJqkLgSdXEGVJo6WLDkyYbpUIfzWpFjuokPK03GxVY0Cqn2GG9oMU725jAilBT6p2Ldg
	 p8dBS7vuzMxEqEuGZCcTcIheWCtn/XR5FuKONBQdguA7Av8VTujqmKijwhr9+rGdAyi0k
	 uIzaBg7AlHMvYK7WJMUjp0UaaBq6/9cbRVr+QNRFp+LRKyWuiP1GMwlDqLtNDECKNNiGI
	 GuRNYTWWux9ODRZElLdTObRbRlvI6nIkLv6ynPm0SJcRKI5HyVSbXqjjXgDHjl4103njK
	 9Be9J5NHlm2yncmaDuxdlECxCxH4y4slKMOd+g/kgl+X6pBME1oPjAX0yVYtzcA7Nyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670519;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=L4z7SSECPdZXZX23+EXVvAixLzjzTCMXRAWTvJwNxL0=;
	b=fgt8spjA8SUfOfVGgzTmTFca/ZLaqCvOga4bbPufZxjGt728EQeYhceTtUpW6kqRUh+t
	 P4idnpSI0MOV/Sw1uXcX/nkR70ipHv71V1o/lwU3nAzgD2jXshf/E5tY3GtFfWxMhBxQm
	 rRLmgy+wGdl8RMbazNYc14EIciF+WvRhrLLizVAKHrVmzNcLhFjUf1oUa+0W9LKfnAtEQ
	 r7LZHhBCdLOfhkcWuQnFEVCaCqwJZIR1681O5ZKHttHXD1S8n3fmSFKO47jrk5OZpaA2l
	 D7505QOURg1Aq7g62UqRZPOJP8bPxxI7MftjMY2VbvCXao51wbGWbIzPb0EPNw6cGTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9NLQBBR;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B834606A31D;
	Mon,  7 Dec 2026 19:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B834606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9NLQBBR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796670519; x=1828206519;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L4z7SSECPdZXZX23+EXVvAixLzjzTCMXRAWTvJwNxL0=;
  b=H9NLQBBRIZ0vK+2QQtcCoeTbJc5gZCTHjFJg3urt7UfXmudolINlje7q
   TRcfIIJFtz4junXmb3UQiUPL7gJZ5ncnhRfbwCSnZ2mIzuTRRUvfXjP9S
   UhE2SrzlDpj7XwD/IGsWgq0FAlQ5w4a43VYlfq1YaOD3K2pmbVWivNohE
   vO8FhEz5ZOYpljkU70/nJAw8w7WwjwNbZGpnqrXCe7dY4WPRoaxfIb8jR
   BBDT0hmCyf/nEUsvyw0VL3175DyQkZNCxqGIyTrVUrNZqKxfry6o9zjUm
   ksdq9YwkNW0QsLXTr690zHhCz18G3UapwQWpTfLQrsmQPd+itn8GfLHMu
   w==;
X-CSE-ConnectionGUID: uv5KzHzxQeyLrNoJD8TVPQ==
X-CSE-MsgGUID: xlIEKZxnQ5CncELt7HEmHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5643738"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5643738"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:08:39 -0800
X-CSE-ConnectionGUID: nXdzDlhBS5eRp1rEeKcu8w==
X-CSE-MsgGUID: CSukSdmdQfqdD1uSdTtCKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15159652"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:08:33 -0800
Date: Mon, 7 Dec 2026 21:08:31 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Daniel Golle <daniel@makrotopia.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v2 4/5] x86/platform: Add MaxLinear Lightning Mountain
 SoC option
Message-ID: <axcEL-tTVb2ASwaX@ashevche-desk.local>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <c99c951c1657d78188e25b099a8a48c0ff60a0ff.1796654085.git.daniel@makrotopia.org>
 <6baf3c27-3eb5-4554-88d3-e327710efe3f@intel.com>
 <axb9VfA-W4Z1RhK6@ashevche-desk.local>
 <b1f837c9-2c84-4a49-aded-8761772e1c49@intel.com>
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
In-Reply-To: <b1f837c9-2c84-4a49-aded-8761772e1c49@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 10:47:05AM -0800, Dave Hansen wrote:
> On 12/7/26 10:39, Andy Shevchenko wrote:
> > Is the 2026 correct year there? I think we also need a double check on that.
> > The chip itself is like few years old already if I'm not mistaken.
> 
> 2026 is just an example from me who knows nothing about this hardware.
> I'm assuming the experts will fill in actual, real dates.

Yep, that's exactly what I implied with my previous reply.

-- 
With Best Regards,
Andy Shevchenko


