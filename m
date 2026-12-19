Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693151;
	b=QwbBAhxjbYP5OQ5fa+CFMYKuNZRofxdiBp5HTQ29AqzIw68Um+aomjIOIl8KfWzAssEj
	 ASQX2e3pRNdB4ATyK1S3JszQqSIW33MLwBYtfT/u/hlR36W8NONisDr/7o+I6Ru6/V0s4
	 PecnB1+jVVhtF5aM2Z1AGlqmvEyHBwH+a+pHfBYzbQncsQIHD7Z1hk8WYdjTqoluib+M3
	 gflkGjdbcNqIQ2DkegSl/FdQc0sFa2OPFEEI4FgXUb9fdgGdO7eg+DznT7NGLCeLBdHMx
	 ihW06YbiuJsY89eEElP/7hQ7h9dCDOoxIv8KZjeiFFuWKp28mAVSPOZ2U05iw3PKcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693151;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=wQs87iOLVIZyyJHV86OfdfgXgktN3jIoMG79YgE4OPw=;
	b=uO8S7IM+GJ1+OQiiEWJBLjr3etQUxDgrjq7T4iA+zeCbgIUierGle3VLcTde0MWHQSNl
	 GX3iefl2luqflIAu/FpeRc7iz92SL0VrVSzELfYzNGDRK0tbr0HJJENVUCfYDB1aQGdSu
	 dNjsry+W/IoLs9Yfxm6ld/lNZXtigcT2FBbvzhJ1kUolJnerdTm3LYM4dKqV80J3/oDPU
	 fmyFW5Bm9zRzF7e+GhU3Sjmg1lN57BJtdJ+4cbV0NZqIf9269rFgtpPb8Eayfsh0zUVtJ
	 /53Cend37K5bjHSlOxBb8Xu0rt6ax2X4JQfZU2nzQzx4DNGY8iD0wzKBKsrtM4sthAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=mlTpMV2V;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF8E606A32F;
	Sat, 19 Dec 2026 15:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=mlTpMV2V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797693127;
	bh=wQs87iOLVIZyyJHV86OfdfgXgktN3jIoMG79YgE4OPw=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=mlTpMV2V4dgN+isjj6vddbWtII4DrTwqmO04czhmNIsbnYAOXv4vYyRxTcfJMtPF/
	 hHi+daqd175capJogzP3y1CEIWM/75jbp4JLWEugzQ3RUC2ZxJ0T5AwLShA/UyNsNt
	 518SWMlMLcYntVOOtMmHLVyUz0pnBPkQ2AeH6H10=
X-QQ-mid: zesmtpgz7t1797693126tfd3f69f7
X-QQ-Originating-IP: avl9eZj3tBiAiYPIWFPPugZ7Vw6aijlpViW/Wuc/kB8=
Received: from ubuntu2404-4090.lan ( [202.120.234.94])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 23:12:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9468513674434433937
From: Kun Hu <huk23@m.fudan.edu.cn>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: fix use-after-free of ns_writer on remount failure
Date: Sat, 19 Dec 2026 23:12:01 +0800
Message-ID: <CB9247A8165D975F+20261219151202.4027873-1-huk23@m.fudan.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MKC4yYW2untIwvsr6FVr31KBqgBCi4way3yByQmuhO2edXZM0eaOQ52x
	2ozfBX+E4wJ192Jw+MBL3y5iCgMf5bO211QtHzOuFtEATRfkSHfzmh9/IIJmYqmGuVkPwgn
	B8QWeqQzX22s1z66U+xfRyyZudiDIIiqk4tZ03tmyt8toNhSZFkRGnnuV+Tgbhw1+BgNAPY
	qBKoMRav8Em1e9ENfjPlSS9C5LXjAWakANYjH/5eAZ0SsWJLQLd1AGluq/S63DDmcCnSUz0
	esdAg8W6Vl/0dAJVy/gl5o143ONU/4TLeeP0FSj/4Tn++wG1Z+OuKGgBQ34CQOiu9RU37Vd
	6yoOa20kyU2+CoAtWUGnBbT1JJGtk1p31qhjfcZwVH0vuYOkPxIwmImkZOWsIo+Smu2ZAyg
	CmL19fel77qfGHvjekSizpnNmBWeJImhdRkZBVoi7ylR/MhwSondHD3FuZFnWmHvJt/I9iT
	m20TMDeaBlyq37i0NFstt6P4llDBEyB8my3py+UkXM7xDKEjmlJLuyzJo8O/RhH3rlEN7Pf
	cQibStoNptCjgcnjsjOSAJ3cG9Rh0gBVXlyHvWCaBIJkVO1xJ9DxbXr6iRkX540Vy40Cg9+
	wQTLFGwKprrW6VoLXhR8Mbmnn12MAkix0DOEq7ho9VXqY3OKwA8a3RGeJBaK+Xe7J/Ku7KD
	Uj4X+vqvPiFnpdLf0Ci80UZ8y1Dnqnm4l0BwDfcP5v3+gHTl0TGyaXTgVURJKlT9wc5K3p4
	5sFBTFoX/EJ8GGtXPo4+l3qb7uZNdVj57fqSWw373z+Uc5D/Fbe8XJHaGSD1DebsjFnp0FC
	HmdlZkMIqFARu3jefq3dNCOhZ5ABrs9ahPfMuS/FTv01R3SJ4R/yVcQLc6WXEdhwLGCUpYl
	Zx04dRWubSyHdThm1wWF1Iv545STq0Lenm4qthj8qcWxX3bzDmn8J8cIQqY581MQk5n13Hb
	iZehB56ajMn8NAhA/wCWWUBrkTznFUSn70oOehM5ultNXe6IulsiX6AFCc1IZUtTcxL+AQr
	5SUooR1QNkqE1V68exsVRXd8eWbPhwO4+mjAPqGpr74uDbqGbhziawAJEqiLESJ9lvHX66q
	MPhzg+yQ+Y/KIvPHN5hZ0ZEnIWUtvVo/7et76eK5/Mj
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Commit 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on
remount") kept nilfs->ns_writer attached across read-only remounts so
that lockless readers such as nilfs_construct_segment(),
nilfs_construct_dsync_segment(), and nilfs_clean_segments() can use a
non-NULL ns_writer without holding ns_segctor_sem.

However, a filesystem initially mounted read-only has ns_writer == NULL.
On a subsequent read-only to read-write remount, nilfs_reconfigure()
clears SB_RDONLY before calling nilfs_attach_log_writer(), and
nilfs_attach_log_writer() assigns nilfs->ns_writer = sci before
kthread_create() creates the segctord thread (while sci->sc_task is
still NULL and sci->sc_timer is uninitialized).  If kthread_create()
fails, e.g. with -EINTR when a fatal signal is pending, the error path
calls nilfs_detach_log_writer() and frees sci while concurrent tasks
(such as NILFS_IOCTL_SYNC in nilfs_segctor_sync()) that already loaded
nilfs->ns_writer dereference the freed struct nilfs_sc_info:

  BUG: KASAN: slab-use-after-free in _raw_spin_lock
  Write of size 4 at addr ff1100000b607928 by task poc/1025

  Call Trace:
   <TASK>
   _raw_spin_lock
   nilfs_segctor_sync
   nilfs_construct_segment
   nilfs_ioctl
   </TASK>

  Allocated by task 1023:
   nilfs_segctor_new
   nilfs_attach_log_writer
   nilfs_reconfigure

  Freed by task 1023:
   kfree
   nilfs_segctor_destroy
   nilfs_detach_log_writer
   nilfs_attach_log_writer
   nilfs_reconfigure

Fix this by creating segctord and initializing sci->sc_task and
sci->sc_timer before publishing nilfs->ns_writer via smp_store_release()
under ns_segctor_sem (paired with smp_load_acquire() in lockless
readers), freeing sci locally if kthread_create() fails, and deferring
clearing SB_RDONLY in nilfs_reconfigure() until
nilfs_attach_log_writer() succeeds.

Fixes: d0d51a97063d ("nilfs2: fix leak of nilfs_root in case of writer thread creation failure")
Fixes: 8cccf05fe857 ("nilfs2: fix use-after-free bug of ns_writer on remount")
Cc: stable@vger.kernel.org
Signed-off-by: Kun Hu <huk23@m.fudan.edu.cn>
---
Tested on next-20261218 with KASAN, lockdep, and kmemleak enabled using
the concurrent remount/NILFS_IOCTL_SYNC reproducer (301 -EINTR thread
creation failures hit with zero KASAN or lockdep reports) and RO/RW
remount lifecycle tests.

Reproducer & config:
  https://raw.githubusercontent.com/pghk13/poc/main/nilfs2-nilfs_segctor_sync/repro.c
  https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261217.config
 fs/nilfs2/segment.c | 24 ++++++++++++++++++------
 fs/nilfs2/super.c   |  8 +++-----
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
index 05c33c978b82..7992a555f0aa 100644
--- a/fs/nilfs2/segment.c
+++ b/fs/nilfs2/segment.c
@@ -341,7 +341,8 @@ static void nilfs_transaction_lock(struct super_block *sb,
 {
 	struct nilfs_transaction_info *cur_ti = current->journal_info;
 	struct the_nilfs *nilfs = sb->s_fs_info;
-	struct nilfs_sc_info *sci = nilfs->ns_writer;
+	/* Pairs with smp_store_release() in nilfs_attach_log_writer() */
+	struct nilfs_sc_info *sci = smp_load_acquire(&nilfs->ns_writer);
 
 	WARN_ON(cur_ti);
 	ti->ti_flags = NILFS_TI_WRITER;
@@ -2320,7 +2321,8 @@ static void nilfs_segctor_wakeup(struct nilfs_sc_info *sci, int err, bool force)
 int nilfs_construct_segment(struct super_block *sb)
 {
 	struct the_nilfs *nilfs = sb->s_fs_info;
-	struct nilfs_sc_info *sci = nilfs->ns_writer;
+	/* Pairs with smp_store_release() in nilfs_attach_log_writer() */
+	struct nilfs_sc_info *sci = smp_load_acquire(&nilfs->ns_writer);
 	struct nilfs_transaction_info *ti;
 
 	if (sb_rdonly_any(sb) || unlikely(!sci))
@@ -2351,7 +2353,8 @@ int nilfs_construct_dsync_segment(struct super_block *sb, struct inode *inode,
 				  loff_t start, loff_t end)
 {
 	struct the_nilfs *nilfs = sb->s_fs_info;
-	struct nilfs_sc_info *sci = nilfs->ns_writer;
+	/* Pairs with smp_store_release() in nilfs_attach_log_writer() */
+	struct nilfs_sc_info *sci = smp_load_acquire(&nilfs->ns_writer);
 	struct nilfs_inode_info *ii;
 	struct nilfs_transaction_info ti;
 	int err = 0;
@@ -2515,7 +2518,8 @@ int nilfs_clean_segments(struct super_block *sb, struct nilfs_argv *argv,
 			 void **kbufs)
 {
 	struct the_nilfs *nilfs = sb->s_fs_info;
-	struct nilfs_sc_info *sci = nilfs->ns_writer;
+	/* Pairs with smp_store_release() in nilfs_attach_log_writer() */
+	struct nilfs_sc_info *sci = smp_load_acquire(&nilfs->ns_writer);
 	struct nilfs_transaction_info ti;
 	int err;
 	size_t i, nfreesegs = argv[4].v_nmembs;
@@ -2881,17 +2885,25 @@ int nilfs_attach_log_writer(struct super_block *sb, struct nilfs_root *root)
 	if (unlikely(!sci))
 		return -ENOMEM;
 
-	nilfs->ns_writer = sci;
 	t = kthread_create(nilfs_segctor_thread, sci, "segctord");
 	if (IS_ERR(t)) {
 		err = PTR_ERR(t);
 		nilfs_err(sb, "error %d creating segctord thread", err);
-		nilfs_detach_log_writer(sb);
+		nilfs_put_root(sci->sc_root);
+		kfree(sci);
 		return err;
 	}
 	sci->sc_task = t;
 	timer_setup(&sci->sc_timer, nilfs_construction_timeout, 0);
 
+	down_write(&nilfs->ns_segctor_sem);
+	/*
+	 * Publish a fully initialized writer; pairs with
+	 * smp_load_acquire() in lockless readers of ns_writer.
+	 */
+	smp_store_release(&nilfs->ns_writer, sci);
+	up_write(&nilfs->ns_segctor_sem);
+
 	wake_up_process(sci->sc_task);
 	return 0;
 }
diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
index add1bb8a1664..b86259076e59 100644
--- a/fs/nilfs2/super.c
+++ b/fs/nilfs2/super.c
@@ -1180,14 +1180,12 @@ static int nilfs_reconfigure(struct fs_context *fc)
 			goto ignore_opts;
 		}
 
-		sb->s_flags &= ~SB_RDONLY;
-
 		root = NILFS_I(d_inode(sb->s_root))->i_root;
 		err = nilfs_attach_log_writer(sb, root);
-		if (err) {
-			sb->s_flags |= SB_RDONLY;
+		if (err)
 			goto ignore_opts;
-		}
+
+		sb->s_flags &= ~SB_RDONLY;
 
 		down_write(&nilfs->ns_sem);
 		nilfs_setup_super(sb, true);
-- 
2.43.0

