Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617391;
	b=USm5pa2UZyqz2Ap8X2Unf8VFupnY/frxBfo/B8flALomOXqWizezncNj24o2G1G8X9uF
	 6M0AX81qj4yKoFY3nF+RpdTYYswDMa673rmEjkCmuicIce+/W5RXW/0S0yDGxPFOkfkXA
	 fsTRQomzvFsAawlclUs/uUPgS+p4kU8PmnSc7cO4iLrijqYQGvXPZaU5WZwJTcFWHqiMW
	 DRjBAsMtiCghokUncWuKXiMQLWoZl2y3gjNq/ijyXIWhLONezhG3t7NuKWsuknoiqdaEg
	 8gvj+FPmR7CWFAM5/DhuSkcc+bViyFasIfMdbdq0WA8azB8g4j7KVfDeNBBb1wgZulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
	b=RG6KEuCk0nZLQ5HvfHlzruIyhNazHn2HCYqJ9wpugoK5EPlvs0WkHK2ZX0IVDiLg16dx
	 +ETlXMCyHwRHkALSapPz6DjbyY0wOf+ZHFjm1DgkocaZjnphwp+4wmvz5vKHeOdq0OYfG
	 KIs6uWkYlQarmItLh6MwFmyYkBZJHuvH+SKbTfSNZSjS77WAoNTAK4BxFufSbHXyWREQ3
	 zULQqas/tNBSCkOQGb5XXjyCdGu/7Ms01sZ15zXW/b8DtMrZSQjRrQ2l6vlqyhkeYx64T
	 f9drbsPC6Gk3TUtDNnUx+veWMCUYJ/X5nqDiGvgyqm+hYsXPAs4T79wtnlGUpt4aQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7302606A331
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7302606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94958650b09so203808185a.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617390; x=1798222190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=OaH+LQqkPqMPrC2UQaQ9n8V8968oKbmTqW1CT3BmmTfn/nQqitLe4utS62v4az+/Dw
         FVkWu6bxwHP2wKV6/vJCfV447d6pgA8WHIHlqN1XlHLwTqETuixy5Pjihai3ASlOhyWo
         lzrA4USu5KPHjc1FxorF/M6eCtKbphPL+lWP9VuELbeimFEU1tZK4j3qE0SFZTgMWrq4
         R4CMRyOqoLUsfvUOb07tJ9gaadUHDAGBKB5WdL3jlcKW/4F3ilrru1Nwo6q1j/ktv3dy
         mNXv5BgKrWdr3yT/47BgmtDKfLPFZjwcy4xWAYxpezCMzB37dIYFmjY2NPrc9LvOqOIo
         Z9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617390; x=1798222190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=B9TBB5xDp14RoQk18vmaOMHhnjaITRvX1VxTBUc9aHfeM7R+UO/DUIAoUsUAAM4MuF
         9UJEFPHRHzc1pB88D8oUlkbh76hHY5F4ZfJmKRnSn679QX1Gnf2rcSJI5aL76Bq4ZY+T
         5kIim56hFSRdJWpLJx2v3s9B/PmJwgGpgy7WlbPuxl5qZa+WLBdyzopmPmMtWTBC14q0
         9cpAPJjED4idOvQfdPxMXDczx8MppWAQ0Sv7paId+BY+1ErwKnCIgUJyjcMRfCbjsVoO
         sF9ikHUjSia50d+XroA7XVIW+tf0QfV2XLCAdfIr84fW4S8edOi3U1IAHbKCDYg2VIqp
         LVew==
X-Gm-Message-State: AB4q+uGCDr1iABzG+mqQeCmlpPWqgAkDrsNfPkPbvfLhjSFLgf22Kyfz
	FFTz4PJxVtEQaGhoZd/bPIlhQAlhIedJokB3MpikEDh+aP2RrEUO32lR
X-Gm-Gg: AZFdTZeOOdT/JsMDn5o8jT4VbZr4L9Zk5Y9+WlLJfL9FKc9brdRK4lNhmfA2QqIvP0d
	lCWTBwGAQmrvbMS5K6vh2a+wV71OzzG2cIoKwwDsQG85TWvl3f6PCzW8IQx3z4/qnrz+WIeShnp
	H4VGAeEX/qgSGIXTQ3omo2dm20MolLmGyIIiaPfOQCYIeqL9iHlZWKBizFpiMcDxUIRupwc8TVC
	2kU9R35UX9g4drv8g/iIk/o4kxT+4Zro6n4O4CCQTTtBLqGFwE7TPOnIFua1iycwvEldulwVXaX
	CNSEDuvsXrQiRuWWPFvgeDSYma9aurtAMdlJwkf9lQAO5DIVQKP4ifhj3YUb1y9FTy+ngwNzi7D
	WqdgVq0XE8w51PFuRwYoVewKpvBVF9m+GfljZJnj9wAqoDU/2/oYYxPu5DNXaOpAt5vBW32eNuA
	RVrukEt7N9benws2mN71iXBn80KC8ZkrYNnqnGr6KGmG75jkGyDuImM0gkTGRpgYvNGgs0kDr7s
	Sq2LshDYzgP7eYmH+m45Y5QWkEgFwd3gsFR4JBb61jDpbcIAg4acMT5cRc5tdr5FK0dn3xl6llX
	21J5lqhrs8xg07uRtHT7vuk3mAt+qWZ6vjF/35+wn0oEb7HqFe1+2oxRnVEHKLGvleSR0JROp5i
	UkRhL5atIdZsVcQTyuauYb6pHKPw=
X-Received: by 2002:a05:620a:4142:b0:949:72f0:cc12 with SMTP id af79cd13be357-9504eb60e0amr580403285a.64.1797617389654;
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm588059485a.38.2026.12.18.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets and count
Date: Fri, 18 Dec 2026 21:09:40 +0300
Message-ID: <20261218180946.77-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB -
PAGE_SIZE reports a wrong page count.  UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB; ext2 directories can reach
the top of the 32-bit range, and qnx6 stores 64-bit directory sizes on
disk.  Directory loops then terminate early or compute wrong page-local
state.

The helper patches fix the 32-bit page-index-to-byte arithmetic in
ufs_last_byte(), ufs_readdir(), nilfs_last_byte(), nilfs_check_folio(),
ext2_last_byte(), ext2_readdir() and qnx6 last_entry()/qnx6_readdir()
before dir_pages() starts returning the real page count.  Ext2 cannot
persist directories at or above 4 GiB because its on-disk i_size is
32-bit, so one patch also rejects directory growth that would overflow
that field; this also fixes the pre-existing 64-bit wrap.  The ext2
helper patch aligns its page-offset arithmetic with the other
filesystems before the growth limit is enforced.  The final patch fixes
dir_pages() itself.  Keep the six patches together for stable backports
so that the final patch never exposes those shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.  The series applies cleanly on the stated base and
passes checkpatch --strict.  The modified files were built as i386
objects, and dir_pages() was runtime-tested around the 32-bit boundary on
an i386 kernel.  The old expression is correct at 0xfffff000 and starts
returning wrong values at 0xfffff001 (just below 4 GiB): it returns 0 at
the tested sizes 0xfffff400 through 0x100000000 where the fixed helper
returns 1048576, returns 1 instead of 1048577 at 0x100000fff, and at
MAX_LFS_FILESIZE returns 1048575 instead of 4294967295.  No runtime
filesystem tests were run; the filesystem impact described above follows
from code inspection.

Nikolai Dokutovich (6):
  ufs: fix 32-bit truncation of directory page offsets
  nilfs2: fix 32-bit truncation of directory page offset
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 12 +++++++++---
 fs/nilfs2/dir.c         | 10 +++++-----
 fs/qnx6/dir.c           |  9 ++++++---
 fs/ufs/dir.c            |  4 ++--
 include/linux/pagemap.h |  4 ++--
 5 files changed, 24 insertions(+), 15 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

