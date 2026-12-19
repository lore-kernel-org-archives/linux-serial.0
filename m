Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676504;
	b=Hi4PWiQccS9SS6j+FS72GX9i8WZLmpdI9TOnBSfRGa+EI0HIbrVnLcVy6nVBEz4h0fgH
	 ULWNP/QG0E1aYB4PeWIQ4QKixuBcWTcd8vlQkc8Vef3beCNpKsCTUP/chE4M9wlXjmsrK
	 xI0K/RwIOyStlWGxCZCG6rRBu+f9OWq1UN0kT7evs+CBK7HUGDJlm4WGFZvB3zzLF++hI
	 XV9vBE8++sY8D9N4rl2iZkTwaTmx82X8XLyd6YUMWVrvC3egR0Ukj5qD39wuS8pPGgfg4
	 1AsxVzVe2yfJEJdz4vpdNu0EXVbbF+x7EFym1YHSHnn6tpom9fSP03DspBP/zJ6RGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=udNPGRCSnZ4smQJ8Mtk/r+XuzuhejwEO6oT+iPkwBfw=;
	b=5ENuES8rJTksthFL1hzw/uOn29g9gCYzzvZ06KFLRl4UafTy0AJvCLUOweo6tnW+RnOr
	 Vt5wHDOQiTJnYR/w8j6R0vXRLF3VFrAvQfESMPyF8jXllvcFvbTX9JHyOyLtIQJke3RBn
	 oK70ZvJ76oxfmXq/7O4EzhTAXA9KiIKLHC35uEAVDcGoUumo3SZmAZODT4vLFsxXbXpgh
	 BgFWqtxOjaM/Wze0F9XsYLMBMRQmtE2o5oPFB/ilNWX5kAaUdUZ1b4eLXe46z5tCQRzxB
	 Noc0i0d2nuRv4K2p3YOvVpzFP3oFvSJlZ1wkfg0CDR+4j5cmUfwKFHnU/uI3yZIv0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6A7W6cy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D53F606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 10:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6A7W6cy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02BB71F000DA;
	Sat, 19 Dec 2026 10:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676504;
	bh=udNPGRCSnZ4smQJ8Mtk/r+XuzuhejwEO6oT+iPkwBfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V6A7W6cykZxSnvApJ3Sm0nrRlb0xbnYgakrsJB2wth+jIsAsH2NkeRsCCYUrs5A+P
	 erQvA+yBQUFLM0piQIddjJhvRr+YlQ1teIUcDSysixjvje6TPaUM/wzgaIPrQV3zsY
	 B+HBbHUFv48vQzadUucCEmQVTpS/aTf+er2n5PCn1Pp0jrGmwlmUGvBZ31OZAU3ieI
	 MfFgEpffVFvXAS3S8+sMQFkVRRdMFGyuOc+e65CAdNFuwvdFY+BNc++665j9u3pLG6
	 TxIHI+9pxmaoEzlW5l00MyRMNuxfzLHH+k6Uk9bqv/jmDNQJV68YxF3ckUyQuuJNDR
	 VlnWBtvJrMRfQ==
Message-ID: <sashiko-outbox-279345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file
 owner
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261218103344.46366-1-dennylin0707@gmail.com>
References: <20261218103344.46366-1-dennylin0707@gmail.com>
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
Date: Sat, 19 Dec 2026 10:35:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fcntl: f_setown_ex() breaks UAPI by rejecting non-leader TID
  with -EINVAL
- [Medium] fcntl: f_owner_tgid() races with detach_pid() and can clear
  f_owner->pid
- [Medium] fcntl: TOCTOU race in f_setown_ex() on leader exit causes
  spurious -EINVAL
- [Medium] fcntl: racy lockless pid_has_task() check in f_setown_ex()
--

commit 9aa05a2f732ee05d4f922a7920abcf527c14f9b8
Author: Hungyu Lin <dennylin0707@gmail.com>

fcntl: store the thread group's pid as the file owner

This commit changes F_SETOWN, F_NOTIFY, F_SETLEASE, tty, and tun to store
the thread group's pid instead of a thread's pid as the file owner, and
rejects non-leader thread IDs in F_SETOWN_EX with F_OWNER_PID.

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index 9b71bc9d71d15..53c114a2b4ce9 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, =
enum pid_type type,
>  }
>  EXPORT_SYMBOL(__f_setown);
> =20
> +/*
> + * F_SETOWN and SIOCSPGRP name a process, but have always accepted the I=
D of
> + * any of its threads. Use the thread group's pid instead, so that the o=
wner
> + * stays valid for as long as the process lives, and F_GETOWN reports the
> + * process ID.
> + *
> + * Must be called under rcu_read_lock().
> + */
> +static struct pid *f_owner_tgid(struct pid *pid)
> +{
> +	struct task_struct *task =3D pid_task(pid, PIDTYPE_PID);
> +
> +	return task ? task_tgid(task) : pid;
> +}
> +
>  int f_setown(struct file *filp, int who, int force)
>  {
>  	enum pid_type type;
> @@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
>  		pid =3D find_vpid(who);
>  		if (!pid)
>  			ret =3D -ESRCH;
> +		else if (type =3D=3D PIDTYPE_TGID)
> +			pid =3D f_owner_tgid(pid);
>  	}
> =20
>  	if (!ret)

[Severity: Medium]
Can f_owner_tgid() return NULL when racing with process reaping, causing
f_setown() to silently clear f_owner->pid while returning 0?

f_setown() only holds rcu_read_lock().  In f_owner_tgid(), task_tgid(task)
does a plain load of task->signal->pids[PIDTYPE_TGID], while
__unhash_process() detaches PIDTYPE_PID and then clears
task->signal->pids[PIDTYPE_TGID] with WRITE_ONCE() in __change_pid():

CPU0                                  CPU1
f_setown()
  rcu_read_lock()
  pid =3D find_vpid(who)
  f_owner_tgid(pid)
    task =3D pid_task(pid, PIDTYPE_PID)
                                      __unhash_process()
                                        detach_pid(..., p, PIDTYPE_PID)
                                        detach_pid(..., p, PIDTYPE_TGID)
                                          WRITE_ONCE(*pid_ptr, NULL)
    return task_tgid(task)  <-- NULL (data race)
  __f_setown(filp, NULL, ..., 1)  <-- clears f_owner->pid, returns 0

In addition to the unmarked data race against WRITE_ONCE() in
__change_pid(), __f_setown() drops the existing f_owner->pid and skips
security_file_set_fowner() and uid/euid updates when called with a NULL pid.
Reading task->signal->pids[PIDTYPE_TGID] with rcu_dereference() (as
get_task_pid() does) and falling back to pid or returning -ESRCH on NULL
would avoid both issues.

> @@ -250,6 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned l=
ong arg)
>  	pid =3D find_vpid(owner.pid);
>  	if (owner.pid && !pid)
>  		ret =3D -ESRCH;
> +	else if (pid && type =3D=3D PIDTYPE_TGID &&
> +		 pid_has_task(pid, PIDTYPE_PID) &&
> +		 !pid_has_task(pid, PIDTYPE_TGID))
> +		/* F_OWNER_PID takes a process ID, F_OWNER_TID is for threads */
> +		ret =3D -EINVAL;
>  	else
>  		 __f_setown(filp, pid, type, 1);
>  	rcu_read_unlock();

[Severity: Medium]
Does rejecting a non-leader thread ID with -EINVAL here break UAPI
backwards compatibility?

Since commit ba0a6c9f6fce ("fcntl: add F_[SG]ETOWN_EX"), calling
F_SETOWN_EX with F_OWNER_PID and a non-leader thread ID has succeeded and
delivered signals to that thread's process.  With Cc: stable@vger.kernel.org
on this patch, that behavioral change would also be backported to stable
trees.  Normalizing the pid to its thread group via f_owner_tgid() as
f_setown() does would preserve backwards compatibility while still fixing
F_GETOWN_EX and signal delivery after thread exit.

[Severity: Medium]
Can this lockless check return a spurious -EINVAL for a valid thread-group
leader if the leader is reaped concurrently?

f_setown_ex() only holds rcu_read_lock(), so the two pid_has_task() checks
are not atomic with respect to __unhash_process():

CPU0                                    CPU1
f_setown_ex()
  rcu_read_lock()
  pid =3D find_vpid(owner.pid)
  pid_has_task(pid, PIDTYPE_PID) -> 1
                                        __unhash_process()
                                          detach_pid(..., p, PIDTYPE_PID)
                                          wake_up_all(&pid->wait_pidfd)
                                          detach_pid(..., p, PIDTYPE_TGID)
  !pid_has_task(pid, PIDTYPE_TGID) -> 1
  ret =3D -EINVAL  <-- spurious error

In kernel/fork.c, pidfd_prepare() serializes the same two pid_has_task()
checks against __unhash_process() by holding pid->wait_pidfd.lock.

[Severity: Medium]
On weakly ordered architectures, can the same lockless pid_has_task() check
also race with copy_process() during fork and return a spurious -EINVAL?

alloc_pid() publishes the new struct pid with empty tasks[] lists before
copy_process() calls attach_pid(p, PIDTYPE_TGID) and then
attach_pid(p, PIDTYPE_PID) using hlist_add_head_rcu().  Because
pid_has_task() calls hlist_empty() with plain READ_ONCE() and no acquire or
smp_rmb(), a reader can observe PIDTYPE_PID non-empty while speculatively
reading PIDTYPE_TGID as empty:

CPU0 (arm64/powerpc/riscv)            CPU1
                                      copy_process()
                                        alloc_pid() -> idr_replace()
f_setown_ex()
  pid =3D find_vpid(owner.pid)
  [speculative] PIDTYPE_TGID =3D=3D empty
                                        attach_pid(p, PIDTYPE_TGID)
                                        attach_pid(p, PIDTYPE_PID)
  pid_has_task(pid, PIDTYPE_PID) -> 1
  !pid_has_task(pid, PIDTYPE_TGID) -> 1
  ret =3D -EINVAL  <-- spurious error

Paired with the __unhash_process() teardown race above, the two
pid_has_task() checks need proper synchronization or ordering rather than
plain lockless READ_ONCE() loads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218103344.4636=
6-1-dennylin0707@gmail.com?part=3D1
