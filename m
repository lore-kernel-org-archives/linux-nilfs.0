Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316067;
	b=MBlnp2EY+nkIx0nF1r83cnjXFMBAu5MRFZzEITVBUFMOqQQDEztWFKayn8yayUV3sh+l
	 cRA0ibMCCDfnMSNsJHqjcOvovTND4OOzgH3TxBfQUR4eOrVnBui/qJ2PUz6So8mC1sBhx
	 ENUebQY7Y3aHeCSrQqo+ZMU+xJFKmhCoz/Hod15q7BJwsDq7fkoSgoASH+t18c9Iv+M/w
	 5GnGGB+XsoPZ6zbEjUFfyeYjBbbunsuZ43pH/hAC+4bct0PWnT5+7qU2cbBOOtTLz5jvd
	 K6mKWOawfwt8ipVNV0Fxmg4R7p5VHUgUNA8AWb5uTIzW1Fw58hua6q5W4F77i5QFMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316067;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgfgzD3XGp+qmeLV+hn2mY/KutmHGKAvFWgrKVDRGd4=;
	b=GtE/R9pChKxoCaDIPhhoBPLlMAjKH+EZYyTEFPxVI/9Er6Wd72Ob4z/v7vZc3yl8rrNP
	 WCh3maIn2a1wdFI69SW4OVrMh9pRh8Ywrhro76WKYsGMy8byFDrqqY/cjhXb/r3FQNKRN
	 xSWSOm+7dAwcI1r2UanLC0zPEMsYdk7/hJSY4ZQ3sz02UIIBSdVOPbMwRtdiMZDQ0rvr8
	 j/eyxWSYSB2KE7DRrF98QvTb1E4gTfosBiJb6Ojyn6df4cLBdKT0I4CcP8ozDFDPMRV5g
	 FWF2i8kEPuIcrSeEnSPbxk1OoSbRaUlqCpv1gqC1bLXFBkzX0YMm3dxWVz1zh/tiAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=f0qbpCdF;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="vlOq+59/";
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FFC606A32C
	for <linux-nilfs@vger.kernel.org>; Thu,  3 Dec 2026 16:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FFC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=f0qbpCdF;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=vlOq+59/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316065;
	bh=Nd0X1TzuzPio3avoexkg2gonCkclt8z5MFSLJfx5uMg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=f0qbpCdFKUC+3ZIcgQsykKGXjeoSDs/LNl1Xodhi9Wiggf4dIO6Bpbi3/5Kc23oNh
	 RcPVv7iAiDIFnvOkamGRqpvi9n+5f3k7wsJbZDyIFOkKG4vHG9RVs3G19XFHYZT30x
	 5IVQMr7nmwPse8F1qgIvekcDFRi/m/c735KQ7IYZADrq42aUEvhp5gFOE4BunG3bbg
	 MIiYik9DkAiCPl0YZ0AaZ++iNhh29FGOCepY7+45nAPLTxJvdye2rpTFk+WhuF9HLZ
	 U6lFgRuvMAfbSLxbt8nE7dh4lPXEEBfx4sz3WCbyi27B39ml6ALfWL8Ca4CDCA/pia
	 rSFZOWcyee1vA==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id pALayu7JQkCAsCb6DzGxiA
  for <linux-nilfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:41:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316065; bh=Nd0X1TzuzPio3avoexkg2gonCkclt8z5MFSLJfx5uMg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vlOq+59/ejXZcD+m3z2aHFrd/rYF7a49+P6u84Kq1xX0lkT189JB8At1g5ARnUqJT
	 e7RncgKr5GSmIwANt20T72bbhMTRHHT6fHpX9VOOCWHBa5axr5qBuzMCE94M1yA6vB
	 QpgeC7SeN0rlKm51xHEzH5a8IZkQx+QFs90IpDAoyrh20F3DAeR7/wnGjJUM5uYO44
	 oYHsVKUdZ2io73ofai9Fv7WWqNXStibEtAkjaIU5qJUpPLJUwbY/4s1K5MCWzzpT02
	 19Gug/rF5VEMlB/pjKyIDfho60kr5uw7iT7ZaJeh4l89U2DHhtfWqDPXtIR7LDrlIJ
	 pvQhO+vuFVB9g==
X-Session-ID: sCXIiS2rRKmLfJSUX7xMDw
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqY/KoMlFqJZ+HmdFoMq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id sCXIiS2rRKmLfJSUX7xMDw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:41:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>,
	linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: validate segment summary sizes before recovery
Date: Fri,  4 Dec 2026 01:41:04 +0900
Message-ID: <179621427629.2668950.8242567196312880856@skku.edu>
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

Recovery trusts ss_bytes as the initial offset into the segment summary.
A corrupted value larger than the filesystem block size reaches the
BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can likewise
place the recovered data past the logical segment.

Validate that the header fits in its first block and that the complete
summary starts after the header and fits in the declared log.

Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a crafted NILFS2 image whose segment summary header
size extends beyond the filesystem block. Mounting the image requires root
in the initial namespace.

The decoded trace is:

  kernel BUG at fs/nilfs2/recovery.c:268
  nilfs_read_summary_info (fs/nilfs2/recovery.c:268)
  nilfs_salvage_orphan_logs (fs/nilfs2/recovery.c:355
                             fs/nilfs2/recovery.c:693
                             fs/nilfs2/recovery.c:832)
  load_nilfs (fs/nilfs2/the_nilfs.c:352)
  nilfs_get_tree (fs/nilfs2/super.c:1069 fs/nilfs2/super.c:1222)
  vfs_get_tree (fs/super.c:1881)
  fc_mount (fs/namespace.c:1282)

With this patch, the reproducer completes without the
nilfs_read_summary_info() BUG on fe6ff8d5d675. The patch also builds on
the current NILFS tree at 0a99f20855ea.

 fs/nilfs2/recovery.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
index c384325a57d0..b09a2e512e16 100644
--- a/fs/nilfs2/recovery.c
+++ b/fs/nilfs2/recovery.c
@@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector_t start_blocknr,
  * Return: 0 on success, or one of the following internal codes on failure:
  * * %NILFS_SEG_FAIL_MAGIC	    - Magic number mismatch.
  * * %NILFS_SEG_FAIL_SEQ	    - Sequence number mismatch.
- * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
+ * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of range.
  * * %NILFS_SEG_FAIL_IO		    - I/O error.
  * * %NILFS_SEG_FAIL_CHECKSUM_FULL  - Full log checksum verification failed.
  */
@@ -217,6 +217,7 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
 			      struct nilfs_segment_summary *sum)
 {
 	unsigned long nblock;
+	unsigned int header_bytes, summary_bytes;
 	u32 crc;
 	int ret;
 
@@ -234,6 +235,15 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
 		/* This limits the number of blocks read in the CRC check */
 		goto out;
 
+	header_bytes = le16_to_cpu(sum->ss_bytes);
+	summary_bytes = le32_to_cpu(sum->ss_sumbytes);
+	if (unlikely(header_bytes < offsetof(struct nilfs_segment_summary,
+					     ss_cno) ||
+		     header_bytes > nilfs->ns_blocksize ||
+		     summary_bytes < header_bytes ||
+		     summary_bytes > (u64)nblock << nilfs->ns_blocksize_bits))
+		goto out;
+
 	ret = NILFS_SEG_FAIL_IO;
 	if (nilfs_compute_checksum(nilfs, bh_sum, &crc, sizeof(sum->ss_datasum),
 				   ((u64)nblock << nilfs->ns_blocksize_bits),
