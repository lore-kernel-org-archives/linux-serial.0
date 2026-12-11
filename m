Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001832;
	b=SyVYOGOOy/Xak9QlpQUC/Tmp2lZw1EftVMzUanwVxD8FSgLbT9/kRKEZHP1hHBA0n53o
	 NulKoOI7pAx61+xi8ZpJlJQVKyJ/F4QImOq2jPLZWwF8pbiZhUfe8ZG8OcF6rSkz2oJAo
	 XaWUnqUUYO2DXf4abFRNLrgkD/UU5QYwS2ZI1Rj+wrZLelGqOummLhnzReGKCZTaUA6mC
	 ARsXHdloa1uJSuSX6k0xTgMNPr5358jtiy4kzw1DYSOsOFnyjyvoiyzu6ry8qTAyMjTOj
	 phYGQD1csiBoWTM/52wbW04ilqAuWksDvDm1js6ybiCxeJE5ETrv1CvMkXX16uDB0CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KU2tvZP0mvb9RoLwmvZSUSRdosQcBb/PzF5Rbru+eHc=;
	b=QaOytT2lmq1N6ICaqLxocvs5wQ/Srz+s91MCcdwmul5ALWqgY6HihW+lTvr+HMzR1edg
	 FwKIaW+H2oKR1XQLTz0r9NO/Z53JZzX6V6VWdRYKMkcgvd2ZGtUzkCLKBezbAIpUBPZtq
	 RBxevxM0S4HIHN7lPx4uOF8+P3zDcARjIxnRI7GEiIxgeACYoY4TrCWy9j2tPDWSloyqn
	 34YJtTavJS/wkGV90sRmI71rE8tpbu9rm9qHlJAhsVLwpneZMndVIvJJ5jpxntYk+eJxJ
	 orR7li9xVoSlwt48HhUQCygvt7qMOVy4Y1PwKUHQRbWe2mronjUak0p9DQYaDBoCkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZhEBTYvQ;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D76606A325;
	Fri, 11 Dec 2026 15:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D76606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZhEBTYvQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797001833; x=1828537833;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KU2tvZP0mvb9RoLwmvZSUSRdosQcBb/PzF5Rbru+eHc=;
  b=ZhEBTYvQMreOu5MSy6kGjvETzgOhC0Whl7b98Vlbwb2C7qAElAfIVWom
   w6qtevo3Mmb77Ww0S6yf+aDs8HU9RMW4Dx5V2OmsLFM7WBLcOXmteuIQD
   ZZIyjVXlkyrfZWVfRGCc0qekKhYjDy0tBL4QuJc+90BCeUcgXVGjhfHpE
   7eV0jr2Q6t/5K4I5G8vjSLhvjDGokC+uE7viQJw60PVS4j2gNBslJjySP
   /bKvVyn+1e1zcTDVimeMN1rCPTN5L4HcLxdBJ0AAcQ7/Z2gdcuVZDiDwm
   FPcztpJO8cyekdcLYNTdYWBPfWrgOU7avwRyQettmQV1Z7LaRH36MIr9Q
   w==;
X-CSE-ConnectionGUID: 2o4yxmZATB2OF5K3T272ng==
X-CSE-MsgGUID: Gp9NdN8ZRtK7BiDm8qd7RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5929858"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5929858"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:09:25 -0800
X-CSE-ConnectionGUID: rvfXpjQUSP6npH5+xZuYgQ==
X-CSE-MsgGUID: 56C+1GkYQKqCms/LZSKE+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16091622"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:09:21 -0800
Date: Fri, 11 Dec 2026 17:09:19 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, michal.simek@amd.com,
	linux-serial@vger.kernel.org, kees+treewide@kernel.org,
	soren.brinkmann@xilinx.com, jakub.turek@elsta.tech,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] serial: xilinx_uartps: register clk notifier after port
 setup
Message-ID: <axwSH60KdyuG7ahe@ashevche-desk.local>
References: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211145343.1637616-1-yuanfuxie@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 10:53:42PM +0800, Yuanfu Xie wrote:
> cdns_uart_probe() publishes the clock rate-change callback before the
> port pointer it uses exists: clk_notifier_register() is called at
> drivers/tty/serial/xilinx_uartps.c:1754, while
> 	cdns_uart_data->port = port;
> only happens at :1784 (master 07aa4b02beee).  The callback resolves the
> driver data with to_cdns_uart(nb) and dereferences the port at once, so
> a rate change on uartclk delivered in that window runs with
> cdns_uart->port == NULL.
> 
> cdns_uart_clk_notifier_cb() reads port->suspended before it handles the
> event; that load faults as a NULL pointer dereference at offset 0x1c4
> (offsetof(struct uart_port, suspended)) and kills the task running the
> notifier chain.
> 
> Observed on a v7.4-rc6 test kernel with KASAN, with the driver bound to a
> stub clock whose rate is changed in that window:
> 
>  BUG: KASAN: null-ptr-deref in cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>  Read of size 1 at addr 00000000000001c4 by task repro/83
>  CPU: 1 UID: 0 PID: 83 Comm: repro Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   cdns_uart_clk_notifier_cb+0x97/0x760 [xilinx_uartps]
>   notifier_call_chain+0x5d/0x1e0
>   __clk_notify+0xe4/0x140
>   clk_propagate_rate_change+0xf9/0x110
>   clk_set_rate+0x48/0xa0
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 00000000000001c4
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The Submitting Patches is clear what to do with backtraces in the commit
message. Please, read it and act accordingly.

> Move the clk_notifier_register() call after uart_add_one_port() has
> succeeded, so the callback cannot run before cdns_uart->port is set.
> The registration only warns and continues on failure, so no later
> failure path needs to unregister; the err_out_clk_notifier label and
> its clk_notifier_unregister() are removed, and the two failure exits
> that previously jumped there now go straight to err_out_clk_disable.

Rewrite the commit message by yourself, drop this AI slop.

...

> +#ifdef CONFIG_COMMON_CLK
> +	cdns_uart_data->clk_rate_change_nb.notifier_call =
> +			cdns_uart_clk_notifier_cb;

Keep it a single, but slightly longer, line.

> +	if (clk_notifier_register(cdns_uart_data->uartclk,
> +				&cdns_uart_data->clk_rate_change_nb))
> +		dev_warn(&pdev->dev, "Unable to register clock notifier.\n");
> +#endif

-- 
With Best Regards,
Andy Shevchenko


