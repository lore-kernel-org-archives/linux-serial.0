Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343496;
	b=jJ/xnvCtwjM1VS7wJtrJjaoSHOaBqLVpJtT7Yv/TAOovdSDmfV15hz1ggzxieiAbwgkH
	 RYkX8y0ngNqcQQzy1Q8nv9Eu+F1jL5gOqmLPDlHn9e1qPORzjEo6XG8gkJJEjkoFQBGFX
	 R14Yg66m/mi5Ax0VCIcSv/6N8MTymDMGPzpzJovVrZLzZoTa3lCEmKAyTtgmJ53QoGVcX
	 2V1O4M6Xx6eRqxKXyC+45KbZuy+7mtMECptKkXe6yGi0h2tCKtdk1h0RpQvcuHgl4e0tC
	 ++PuHtu1eWr64lxOs6X6tWGtTA9O0XyvZ4BNbXX1QEi6WLmxDQg7/8WLHpDFb3zLe6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J5LRZuU8kq9l7BK0gczl/mrQrze8zWjJxfzeJ4s7uxU=;
	b=b0fRgJx3mwtjyRSb2jzcuYRjn3+YM6GscCS/ArUXk1n+nmmw8LlXL4G1QdgNaYs1M5+v
	 ENbIlp8LWLcpTXhV7ZEqYDS3UBQBgjDuprJeYoIONriTBByj/C/NMeU75DMKH+kl1HbHG
	 13W0cvbEObk192/aMuTS+S4HKgk5IyuE6gWj6H+h1DvurVLpDEhEJ/UYVW9IM7LVVoZYN
	 nC3CAgfr01jgJc17ioyEOPe4PtOzAkXQ2x/WuYrQuiuq7WlCfQss9Evk8C69bkbDt9PPP
	 YQF2kvCFxkRtqsL2OEGNpYNtnbuptSwSGbrJDXyP+prAp8m11faGIxTkThI7HRuGseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="l2/z9oXU";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFDB606A337
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFDB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l2/z9oXU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797343495; x=1828879495;
  h=date:from:to:cc:subject:message-id;
  bh=J5LRZuU8kq9l7BK0gczl/mrQrze8zWjJxfzeJ4s7uxU=;
  b=l2/z9oXUPmNaGerGF4aat/xpTxZgQRWLZhgA/7yZwd8K2T6eurPGf5ZO
   5VmBJqFctv7wWWU+dvEDf1EvK44mTQ9MQrMTls2lnYNUsFwxyfkW+P8kM
   UHzXj/+XYEhzrCqA4CLmMhkPVINZBaIMUuepJW4WqAr2Z+h3jzNyhHJ6g
   VSd9ZYn391Z7wIc5cDKCyx+8ON39y1Xch0AqRbdpTRiEPRzCySElt8chX
   Y6X+J8DcwghVNwjPA+gbAqXsmRZv5VGp/fiIrP4pPKJ1HvtBj4wfuZHXz
   KBqf5eSuyOgkD0WKqLf0OJp1S3i59m8fDucUtd0YO71S3ljRybU4WWM2V
   g==;
X-CSE-ConnectionGUID: +o+STCrPTcKMV+jrFULi6w==
X-CSE-MsgGUID: Cv9MHpjsSYOfD7YIBH5LTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6413595"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6413595"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:04:54 -0800
X-CSE-ConnectionGUID: 5E5XLNILSE6ugv4jfKWsNw==
X-CSE-MsgGUID: 0dFTybwDQymkWDi01H0v/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16925539"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 06:04:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdT98-000000003Jp-0pob;
	Tue, 15 Dec 2026 14:04:50 +0000
Date: Tue, 15 Dec 2026 15:03:53 +0100
From: kernel test robot <lkp@intel.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev, linux-serial@vger.kernel.org,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Subject: [tty:tty-testing 66/71] drivers/tty/n_hdlc.c:544:21: error:
 'file' undeclared
Message-ID: <20261215145420.JNOhxbB4-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Hi Jens,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
head:   8d0b3aabe3bd59d4ae740b8f8f3687cf2564aa48
commit: ad3ec6df4b89359fd0b6577f6eaae6a4a12b8ed2 [66/71] tty: pass the kiocb to the line discipline read and write ops
config: sparc-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215145420.JNOhxbB4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215145420.JNOhxbB4-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/tty/n_hdlc.c: In function 'n_hdlc_tty_write':
>> drivers/tty/n_hdlc.c:544:21: error: 'file' undeclared (first use in this function)
      if (tty_hung_up_p(file)) {
                        ^~~~
   drivers/tty/n_hdlc.c:544:21: note: each undeclared identifier is reported only once for each function it appears in


vim +/file +544 drivers/tty/n_hdlc.c

^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  512  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  513  /**
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  514   * n_hdlc_tty_write - write a single frame of data to device
724ac070ffc7a1e drivers/tty/n_hdlc.c  Jiri Slaby        2020-08-18  515   * @tty: pointer to associated tty device instance data
ad3ec6df4b89359 drivers/tty/n_hdlc.c  Jens Axboe        2026-12-14  516   * @iocb: the write's kiocb
724ac070ffc7a1e drivers/tty/n_hdlc.c  Jiri Slaby        2020-08-18  517   * @data: pointer to transmit data (one frame)
724ac070ffc7a1e drivers/tty/n_hdlc.c  Jiri Slaby        2020-08-18  518   * @count: size of transmit frame in bytes
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  519   *
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  520   * Returns the number of bytes written (or error code).
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  521   */
ad3ec6df4b89359 drivers/tty/n_hdlc.c  Jens Axboe        2026-12-14  522  static ssize_t n_hdlc_tty_write(struct tty_struct *tty, struct kiocb *iocb,
49b8220cee4aa3d drivers/tty/n_hdlc.c  Jiri Slaby (SUSE  2023-08-10  523) 				const u8 *data, size_t count)
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  524  {
75011682e7c57b0 drivers/tty/n_hdlc.c  Jiri Slaby        2020-02-19  525  	struct n_hdlc *n_hdlc = tty->disc_data;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  526  	DECLARE_WAITQUEUE(wait, current);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  527  	struct n_hdlc_buf *tbuf;
5655b16ea5cf004 drivers/tty/n_hdlc.c  Jiri Slaby (SUSE  2023-12-06  528) 	ssize_t error = 0;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  529  
b18d1c2efa47f7f drivers/tty/n_hdlc.c  Jiri Slaby        2020-03-16  530  	pr_debug("%s() called count=%zd\n", __func__, count);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  531  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  532  	/* verify frame size */
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  533  	if (count > maxframe) {
f3c2e27750ea42b drivers/tty/n_hdlc.c  Jiri Slaby        2020-02-19  534  		pr_debug("%s: truncating user packet from %zu to %d\n",
f3c2e27750ea42b drivers/tty/n_hdlc.c  Jiri Slaby        2020-02-19  535  				__func__, count, maxframe);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  536  		count = maxframe;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  537  	}
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  538  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  539  	add_wait_queue(&tty->write_wait, &wait);
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  540  
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  541  	for (;;) {
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  542  		set_current_state(TASK_INTERRUPTIBLE);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  543  
2f4e83537161c23 drivers/tty/n_hdlc.c  Johan Hovold      2026-10-28 @544  		if (tty_hung_up_p(file)) {
2f4e83537161c23 drivers/tty/n_hdlc.c  Johan Hovold      2026-10-28  545  			error = -EIO;
2f4e83537161c23 drivers/tty/n_hdlc.c  Johan Hovold      2026-10-28  546  			break;
2f4e83537161c23 drivers/tty/n_hdlc.c  Johan Hovold      2026-10-28  547  		}
2f4e83537161c23 drivers/tty/n_hdlc.c  Johan Hovold      2026-10-28  548  
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  549  		tbuf = n_hdlc_buf_get(&n_hdlc->tx_free_buf_list);
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  550  		if (tbuf)
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  551  			break;
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  552  
ad3ec6df4b89359 drivers/tty/n_hdlc.c  Jens Axboe        2026-12-14  553  		if (tty_io_nonblock(tty, iocb)) {
c72f527c104cae8 drivers/char/n_hdlc.c Paul Fulghum      2008-07-22  554  			error = -EAGAIN;
c72f527c104cae8 drivers/char/n_hdlc.c Paul Fulghum      2008-07-22  555  			break;
c72f527c104cae8 drivers/char/n_hdlc.c Paul Fulghum      2008-07-22  556  		}
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  557  		schedule();
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  558  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  559  		if (signal_pending(current)) {
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  560  			error = -EINTR;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  561  			break;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  562  		}
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  563  	}
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  564  
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  565  	__set_current_state(TASK_RUNNING);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  566  	remove_wait_queue(&tty->write_wait, &wait);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  567  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  568  	if (!error) {
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  569  		/* Retrieve the user's buffer */
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  570  		memcpy(tbuf->buf, data, count);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  571  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  572  		/* Send the data */
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  573  		tbuf->count = error = count;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  574  		n_hdlc_buf_put(&n_hdlc->tx_buf_list, tbuf);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  575  		n_hdlc_send_frames(n_hdlc, tty);
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  576  	}
1035b63d3c6fc34 drivers/tty/n_hdlc.c  Paul Fulghum      2011-01-18  577  
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  578  	return error;
^1da177e4c3f415 drivers/char/n_hdlc.c Linus Torvalds    2005-04-16  579  

:::::: The code at line 544 was first introduced by commit
:::::: 2f4e83537161c2337471b9189dd22e7f0125f736 tty: n_hdlc: fix missing write() hangup check

:::::: TO: Johan Hovold <johan@kernel.org>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
