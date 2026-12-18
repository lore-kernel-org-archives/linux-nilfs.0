Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614882;
	b=v8NlLv1TGYa0/kb12g/Si/yfZeM2TrwaQ85982bM1zpKPWEet3gN+xW+Max1XnAHEpXv
	 XcNYApBgtJcHf/9fzEqYA8IJiXnh3/MEYvUoELHYeyF+8XoZLANxpldSJP7VG8tTZFiDw
	 r+Iqy5hewO7p+m+y1xMLWrJ7K+/fUsE784JsfdGJXWx3nTbaG8a/hajfpOgN+u3dh+JNT
	 P1Ijew7tI4/YD+b6dtDyTQvA/jV8KJoTFxWBmfWRPtq39o1cAacQHW/X4tB6aJkk304V1
	 uWt8ekJabTZASA09yQY9NA1Yj4msnCmML/ApPuq3ZFV50r1V7UCKNFB0aWfGQgc0Jcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614882;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=3p9+uIpsH7TXY5Lh+wWhkzOCCNDq2TAZJV949ZQS+0s=;
	b=nxQcHiurNNhtApEjeNDZMBcLlauqVjFVgHSq6pCY55WTnM2p8jzDhx8G6U9Ncizi0Gi9
	 yShg3J+CLbNqv2rovPY9umJDBF1AGyBrMMB8JNIEDnHt5mRLoMuiikhQXz8HJPfQrlqLC
	 Jnw2UqfYaVC/mKfgBWwWcqNqNBjBihyNDXrizEmpZ2CltxeinSDMc3Cfv+68Oj8s1m5/B
	 hm0FTjQalu6G1m6CjUeBH5929cwG9zh+UCsQRKo7Gcz4yu5BWJHwb2nB1GHRjiw3LEu2C
	 +0sx6r9y9y/wHP2W0kw8WyZyLQq97XEBVlpZf+5PHHbUC6hmgr8MZfIWlvw6LvH9SuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b="XK3/1p+f";
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4F4606A32D;
	Fri, 18 Dec 2026 17:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=XK3/1p+f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797614858;
	bh=3p9+uIpsH7TXY5Lh+wWhkzOCCNDq2TAZJV949ZQS+0s=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=XK3/1p+fTY3j8IenoIZau/BXh+zKn1pjISxQjJghEhZVnUzbGIVR9kKsKqSzPsYWz
	 9R39OJRy3rsv3nUrmySX/nXJxdl1Y9f9Gy7Rtj+7dNxyxQMh5Rh+8W07/cR+t5Mfuh
	 KFBCc9knERyY0Wd6YC7mZZOSY+Q2xTgi1jC5kTgk=
X-QQ-mid: zesmtpgz6t1797614856t7eb637fc
X-QQ-Originating-IP: dsp81w+wTgw5FcRWxeSzJbWQa390r5MX2tHEm25ocRA=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 01:27:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14817824589947836703
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [BUG] nilfs2: slab-use-after-free of nilfs_root in nilfs_permission()
Message-Id: <2F6D1D4E-9229-46C8-A1A3-75982002E6EA@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:27:24 +0800
Cc: linux-nilfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: ObFHHlrAm440RaWcN0bgG3lUSnXzxWvgU0RvhjEAm0KUEM5OUV5fHUyM
	2bnIX+/PDYmj8VX7wTr/QmN2ZKcQBS9MjlDJfp8JvOdoxoOPFpT6kcCVg+XyAXSLWnmrbzF
	EhUwaZGUAQNcC3SIaAp206zRKOBRATirVHLfyJtSWyHb7tcjY7yxGFH2bA/lqDptC/SmddR
	ApCIcGdjt2X2UJrmnc9ESf6yojki00r7UE8F4ch+EPdPjpTm1KE7e/8wOsfDTYGrXkFLrQd
	Izz1RTJBZLA2CXDEcZkzjsQ2EgAwX5tL7uXlyQMliyRPk95/Pt9GnZk5BqDDExHtZqwShUN
	vSNjkVG4m3sGKfq1aedZK2vLvNlLeVvzhbyz0eBQzeFc+czoxIxks7WGgt6awFocjATEDBJ
	j32G1abWAGoUbjYcN/8SyAzzLAZQ10WbH0SQdmh0GRa8Lv6GCS7Cy1aV4k1n5qDOB3U7dSp
	WXP4evTk0EyEd/+FePiSUKTfUY+BVffRCUtcG/h0kufZGHWtlogSRneuj/kjWFCGjqEDsHR
	2YI3jRK0aAX+UUNCPHwWO4/WLvg+xToa6aXC+ow3mOaOfnG0I1rw9iM2Zd1Wbv8teG2T/Bh
	FmM8+DjOpjfuxq7wBrDLLM1+99OvcNAyum//jmMWGKFq5nrQrTHHmKmXvBUO98UlIZg+VDC
	GFhu5XEZn8WAQ6TaI6zwi5hnbHq09fCiSmpvdkBkHsBrHajt6YmQgH1pdGu+Eg0qUKWqhHu
	E8ujCHtzMJ9qtE3fy5cxeTBbAM24DDofgYJ/8V7FHSoMfehiPpuzSzONlGaAY6qvofJA0TT
	ZhnjgTxuXtkcG//JGZYLklaBkhKLGZnyf0kAlJymFf/4lTMma7l+ooytuKCmUyR1VW5Iu9H
	L/TqYPrWbYCRyNnLgXjfncj/+w4wzUM2nIifFxC1Uce7kJNTxokJEwxetj+EYq4pCmqfurS
	hOWxLPn6d06rdVxQb59R+TrvhHEgHOlRlgeOJunHZk6ViWg38Qvoa8mzvjzyIt+nAvlwJXk
	nDIOxOO9AJg34fy7i/DmehmLOUPj8=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Hi Ryusuke and Viacheslav,

I hit a slab-use-after-free of struct nilfs_root in nilfs_permission()
on next-20261217 (4ec6bc80cce1).

In the reproducer, a nilfs_root allocated via =
nilfs_find_or_create_root()
on mount gets freed when drop_caches triggers inode eviction
(nilfs_evict_inode -> nilfs_clear_inode -> nilfs_put_root at
fs/nilfs2/the_nilfs.c:951). A subsequent linkat() call still reaches
nilfs_permission() (fs/nilfs2/inode.c:926) on an inode holding that
dangling i_root pointer and performs an 8-byte read of root->cno from
the freed 192-byte object.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_permission/=
repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-use-after-free in nilfs_permission =
(fs/nilfs2/inode.c:926)
Read of size 8 at addr ffff88800ffa3100 by task poc/247

CPU: 0 UID: 0 PID: 247 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load8_noabort (mm/kasan/report_generic.c:381)
nilfs_permission (fs/nilfs2/inode.c:926)
inode_permission (fs/namei.c:583 fs/namei.c:654)
may_linkat (fs/namei.c:1347 fs/namei.c:1387)
filename_linkat (fs/namei.c:6107)
__x64_sys_linkat (fs/namei.c:6139 fs/namei.c:6134 fs/namei.c:6134)
</TASK>

Allocated by task 247:
 __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
 __kmalloc_cache_noprof (include/linux/kasan.h:268 mm/slub.c:5750)
 nilfs_find_or_create_root (include/linux/slab.h:984 (discriminator 2) =
include/linux/slab.h:1305 (discriminator 2) fs/nilfs2/the_nilfs.c:886 =
(discriminator 2))
 nilfs_attach_checkpoint (fs/nilfs2/super.c:560)
 nilfs_get_tree (fs/nilfs2/super.c:975 fs/nilfs2/super.c:1269)
 vfs_get_tree (fs/super.c:2171)
 fc_mount (fs/namespace.c:1295)
 do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
 path_mount (fs/namespace.c:4508)
 __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)

Freed by task 247:
 __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
 kfree (include/linux/kasan.h:240 mm/slub.c:2807 mm/slub.c:6704 =
mm/slub.c:7014)
 nilfs_put_root (fs/nilfs2/the_nilfs.c:951)
 nilfs_clear_inode (fs/nilfs2/inode.c:829)
 nilfs_evict_inode (fs/nilfs2/inode.c:843)
 evict (fs/inode.c:832)
 prune_icache_sb (fs/inode.c:874 fs/inode.c:1035)
 super_cache_scan (fs/super.c:312)
 do_shrink_slab (mm/shrinker.c:452 (discriminator 12))
 shrink_slab_memcg (mm/shrinker.c:569)
 shrink_slab (mm/shrinker.c:647)
 drop_slab (mm/vmscan.c:374 mm/vmscan.c:392)
 drop_caches_sysctl_handler (fs/drop_caches.c:68 fs/drop_caches.c:51)
 proc_sys_call_handler (fs/proc/proc_sysctl.c:717)
 proc_sys_write (fs/proc/proc_sysctl.c:743)
 vfs_write (fs/read_write.c:580 fs/read_write.c:672)
 ksys_write (fs/read_write.c:724)
 __x64_sys_write (fs/read_write.c:735 fs/read_write.c:732 =
fs/read_write.c:732)

The buggy address belongs to the object at ffff88800ffa3100
which belongs to the cache kmalloc-part-01-192 of size 192
The buggy address is located 0 bytes inside of
freed 192-byte region [ffff88800ffa3100, ffff88800ffa31c0)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 =
pfn:0xffa3

Memory state around the buggy address:
 ffff88800ffa3000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ffff88800ffa3080: 00 00 00 00 00 fc fc fc fc fc fc fc fc fc fc fc
>ffff88800ffa3100: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff88800ffa3180: fb fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc
 ffff88800ffa3200: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

Note: this was found using automated testing with LLM assistance=20
and manually verified on next-20261217.

Regards,
Kun Hu=
