Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682196;
	b=bprO84GkQfg5Z3sQA7AFPJfQJzDggPOguXsK6KTDMsi+CgZLDnNYGghjmm2iLL97Ocqh
	 jiIzpjBAIq3Hzs4nXzganL8tHrDqRy8Kdp3vnqlHIIhgZgR49X1znnUX0XBjF5GCTwoD3
	 PMQ1Wxz8BWZMaM7X8ZG27plNz6BW6cWhioD50YNBUIPcBUMt29mdrtmhAitqHV0vPrd08
	 wnEvtr8cHSkBL2MBvFMXJdQpVzR9kI5vCC2v++/H2jjWBhKRtbXoABjyIsc51Lb2vGsSs
	 COyqvW/iAj70ypEbq996CicDmf70qbqWxllxrkBg92uZ70l9FVK1FeUT8h2qoUk8wnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682196;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=I4q4fK5SdJsln3APD0b3AEHNiUb/UA1VubKXBVP0tgY=;
	b=JtBJPkmAU+ADIDSBJDS2jThJjMvyN+LwEXD4nFI0EpTTZJ5JuWn72BMSKQKEaU9sgi6T
	 treocXSLwIHfkBB8F9XsA6w7ui6PNt4nA/f7PaUN8q1r3qpy10BSt+bv7hW0tG/DtRRYr
	 GVYYTXf6xQIqt9I2OnUwKC2rmTdn4P16eU4x3gVe29ReA/1uhCQolzBwSuyko2qHh3fh9
	 fDyJYmCdFDDoHWtI7REmYQG01w4IoAURPEceYxdWhZ2DB74ptOIljuVPlL6KSkaH9C2pu
	 JwaVwEeGsX9PAdFrNUx9ARLeQ3HBjVrR4tSOc5ozMinvMX0hmOlPoFvWtLTsYCjZItg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=FDIkZNg2;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D5C606A32F;
	Sat, 19 Dec 2026 12:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=FDIkZNg2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797682179;
	bh=I4q4fK5SdJsln3APD0b3AEHNiUb/UA1VubKXBVP0tgY=;
	h=Mime-Version:Subject:From:Date:Message-Id:To;
	b=FDIkZNg2OvS/IrMj8azOF4MNhkC+DN6yfcD3ohF3IfGztDotAr0A5DTz5IKvTjNOl
	 de8jC46j4EA3SixYGjr337KpsKCH4tWmkWkjxCLjil2y5c1G+wEdcc+QiPBSfwILIA
	 8eYBId7/pPBWUXQ2s5K2LRdwFsKPI+p2RxRG76GQ=
X-QQ-mid: esmtpsz16t1797682177t9d5d8249
X-QQ-Originating-IP: nK0BaoOUvNdK5uz5hdDZCI9w5bodgS1f6YgRK/UNUa0=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 20:09:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5487651857071892169
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [BUG] nilfs2: slab-use-after-free of nilfs_root in
 nilfs_permission()
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
In-Reply-To: <cb8aa2d85d6d0df06ba0679681663b8185d0bc4a.camel@dubeyko.com>
Date: Sat, 19 Dec 2026 20:09:25 +0800
Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 linux-nilfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <DB990D98-2B3B-4714-BE8B-339944FD08EA@m.fudan.edu.cn>
References: <2F6D1D4E-9229-46C8-A1A3-75982002E6EA@m.fudan.edu.cn>
 <cb8aa2d85d6d0df06ba0679681663b8185d0bc4a.camel@dubeyko.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: ODRYyT/nCjpGKvj7E07fJMq+ClehVl0HEEab85bJKmvuhMr6sibebUHu
	jruJ9IudxPMxJ1AT8LTpE6FEzYiqEvKHgRJLA4F+oYfazLXKdnwCWRZ+yUvDh5putsddyUn
	s6I7HEoAW2Wb8oUgGW+B57tuXLVLQJHSqqKcMCndXDUAsjF2dBDM/c1CsCLnpNaFm3/wpa0
	68vzcBUgCuc4G6DPaaoy+A906O03j3EcLwRZ2u9LnMsSzUsbN7QjwCNPwnhlY21nTacco4R
	nSKPffkpTJGZXAtLQsRPIXif+xCgKVZwIXzBNnodm6SS8M/fwreHuFu1P+dkWvZrQidr/co
	/mCVMQRY5ZcgoSMLnErL7ZDtiIsCgLwqlRqZ2SVvuSz7qc1Bt9HKIvg4c72PM6N1oR3GtRN
	4LELBMEdHc9sqkEcHghCM79TV4zfoi5gZB9vTHFxRihkNXEg8baUSg7P+CugjccTXvHxmyE
	F2HXBkkwMHJNm8kxmihRn4p0Eq5v2HhRksgKdH3LN6Yg5TnKE2IlNEHlXk9yxW2S1u+K+XF
	yCUssBzLSIDwau2TVWWe722R7uuCOsoFb02nNLGuIlJeq6cjn8wHXejU8OkfQb2ImnQDlOq
	xRYMdeXLqCouxdN4S3a38wnxR8MI8LGMbw/Rxvi664nfdBrDENBllCRja4D1Q5LisKTdnBm
	FtjBFKr6xUL4wRD40Mg8fcH/6EpvlD6lnGYw1P073EnceIbtLfegp3aS7M3o8/hueyKZRpK
	mfAJVezYnd5c0HehX0TVmIqvHjuAMVwLgTZcZk1TNalRiP4VCDTZZ4+7GgIZPjPAJvBfwG+
	qhfvmxYr8sF/JfKwb82grgL0wBOUDcxoqYAaQ45rhMjjqPejy5GhxR8+8pTQZqAmAzfujHO
	7bii+8bjiUtS0Z3CSf1Iw2fDusjo6Qfs+aiWp8j2/+k4/WHogpp3WtpYUzNcfSXdzjNaazn
	YUY2ncAIVIF3Hl6Y0kJytJPV2et/8KqDICBzqrZaRZWqA5/iEMOIjIdEhF6S6Q7HlgxHomu
	mTURjaDf9Tz5PuixlQ1ThdGnVotLLwb5CbNbZijqc0ehJul5TX
X-QQ-XMRINFO: M/715EihBoGSBx7R9ipLWLNLWHKpnYseTQ==
X-QQ-RECHKSPAM: 0

Hi Slava,

Sure, I looked into the nilfs_root refcounting and just sent a patch
for review.

Regards,
Kun

> 2026=E5=B9=B412=E6=9C=8819=E6=97=A5 06:25=EF=BC=8CViacheslav Dubeyko =
<slava@dubeyko.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> On Sat, 2026-12-19 at 01:27 +0800, =E8=83=A1=E7=84=9C wrote:
>> Hi Ryusuke and Viacheslav,
>>=20
>> I hit a slab-use-after-free of struct nilfs_root in
>> nilfs_permission()
>> on next-20261217 (4ec6bc80cce1).
>=20
> Thank you for the report. Would you like to fix the issue?
>=20
> Thanks,
> Slava.
>=20
>>=20
>> In the reproducer, a nilfs_root allocated via
>> nilfs_find_or_create_root()
>> on mount gets freed when drop_caches triggers inode eviction
>> (nilfs_evict_inode -> nilfs_clear_inode -> nilfs_put_root at
>> fs/nilfs2/the_nilfs.c:951). A subsequent linkat() call still reaches
>> nilfs_permission() (fs/nilfs2/inode.c:926) on an inode holding that
>> dangling i_root pointer and performs an 8-byte read of root->cno from
>> the freed 192-byte object.
>>=20
>> Tested on:
>>   linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>>   x86_64 QEMU, gcc 11.5.0
>>=20
>> Config & reproducer:
>> =20
>> =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
>> =20
>> =
https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_permission/=
repro.c
>>=20
>>   gcc -O2 -pthread repro.c -o repro && ./repro
>>=20
>> KASAN report:
>>=20
>> BUG: KASAN: slab-use-after-free in nilfs_permission
>> (fs/nilfs2/inode.c:926)
>> Read of size 8 at addr ffff88800ffa3100 by task poc/247
>>=20
>> CPU: 0 UID: 0 PID: 247 Comm: poc Not tainted 7.4.0-rc7-next-20261217
>> #1 PREEMPT(lazy)
>> Call Trace:
>> <TASK>
>> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>> print_address_description.constprop.0 (mm/kasan/report.c:378)
>> print_report (mm/kasan/report.c:482)
>> kasan_report (mm/kasan/report.c:595)
>> __asan_report_load8_noabort (mm/kasan/report_generic.c:381)
>> nilfs_permission (fs/nilfs2/inode.c:926)
>> inode_permission (fs/namei.c:583 fs/namei.c:654)
>> may_linkat (fs/namei.c:1347 fs/namei.c:1387)
>> filename_linkat (fs/namei.c:6107)
>> __x64_sys_linkat (fs/namei.c:6139 fs/namei.c:6134 fs/namei.c:6134)
>> </TASK>
>>=20
>> Allocated by task 247:
>>  __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
>>  __kmalloc_cache_noprof (include/linux/kasan.h:268 mm/slub.c:5750)
>>  nilfs_find_or_create_root (include/linux/slab.h:984 (discriminator
>> 2) include/linux/slab.h:1305 (discriminator 2)
>> fs/nilfs2/the_nilfs.c:886 (discriminator 2))
>>  nilfs_attach_checkpoint (fs/nilfs2/super.c:560)
>>  nilfs_get_tree (fs/nilfs2/super.c:975 fs/nilfs2/super.c:1269)
>>  vfs_get_tree (fs/super.c:2171)
>>  fc_mount (fs/namespace.c:1295)
>>  do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
>>  path_mount (fs/namespace.c:4508)
>>  __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748
>> fs/namespace.c:4725 fs/namespace.c:4725)
>>=20
>> Freed by task 247:
>>  __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
>>  kfree (include/linux/kasan.h:240 mm/slub.c:2807 mm/slub.c:6704
>> mm/slub.c:7014)
>>  nilfs_put_root (fs/nilfs2/the_nilfs.c:951)
>>  nilfs_clear_inode (fs/nilfs2/inode.c:829)
>>  nilfs_evict_inode (fs/nilfs2/inode.c:843)
>>  evict (fs/inode.c:832)
>>  prune_icache_sb (fs/inode.c:874 fs/inode.c:1035)
>>  super_cache_scan (fs/super.c:312)
>>  do_shrink_slab (mm/shrinker.c:452 (discriminator 12))
>>  shrink_slab_memcg (mm/shrinker.c:569)
>>  shrink_slab (mm/shrinker.c:647)
>>  drop_slab (mm/vmscan.c:374 mm/vmscan.c:392)
>>  drop_caches_sysctl_handler (fs/drop_caches.c:68 fs/drop_caches.c:51)
>>  proc_sys_call_handler (fs/proc/proc_sysctl.c:717)
>>  proc_sys_write (fs/proc/proc_sysctl.c:743)
>>  vfs_write (fs/read_write.c:580 fs/read_write.c:672)
>>  ksys_write (fs/read_write.c:724)
>>  __x64_sys_write (fs/read_write.c:735 fs/read_write.c:732
>> fs/read_write.c:732)
>>=20
>> The buggy address belongs to the object at ffff88800ffa3100
>> which belongs to the cache kmalloc-part-01-192 of size 192
>> The buggy address is located 0 bytes inside of
>> freed 192-byte region [ffff88800ffa3100, ffff88800ffa31c0)
>>=20
>> The buggy address belongs to the physical page:
>> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0
>> pfn:0xffa3
>>=20
>> Memory state around the buggy address:
>>  ffff88800ffa3000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>>  ffff88800ffa3080: 00 00 00 00 00 fc fc fc fc fc fc fc fc fc fc fc
>>> ffff88800ffa3100: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>>                    ^
>>  ffff88800ffa3180: fb fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
>>  ffff88800ffa3200: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>>=20
>> Note: this was found using automated testing with LLM assistance=20
>> and manually verified on next-20261217.
>>=20
>> Regards,
>> Kun Hu
>=20

