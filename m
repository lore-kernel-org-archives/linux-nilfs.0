Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544277;
	b=OrCjbtVrdqvuRD4E5Y8LSw++ZiImR7s9ZOWSwcmwu1D7lv2dSCH9i3dX69DO8bIXQ1e8
	 /FkfTboCPlbGfugMz3Sam97oDQaDbP56einhSyD8BOZOSuNHsKh0a8NvB0Fmn1UN7jar5
	 4BGFVw3tMqiUFhAoGvD8+c2Cj0u5pmLiCcE2NeVKx3UVRvxTRkGe+ktTtPTehqNltRqlT
	 4Al/+bqxwPNJnVqxFw4dwaM+vru0wci3+haGlJ8+meHOwlrYVH8WoMpt1Aqj3q+sR2QfR
	 GyUhn37b22suLXw4PVXCBxfIBG/iybjinoOygZN5JFCLjtv4TyBeQgUSEW6/4jE6X1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544277;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TmqtHrLZckGrdMK/AbI+ykhVJLyFiNHI989d6TV2t8M=;
	b=zZX6Wh52/otlz6oYfs9w7g9VgTm18MoO1gVNbKForojhCqdpXe9BcnudFoVMNqQKSOOC
	 OQKIFDVlEER6x+RoQaKwan167HETgEZc6lhN6WVCAu7vShlpZ/FlimYuFpoyxlbMB7RjL
	 H7qfE2WTxM8XllbgLh1CboWZkwl4YL3q8wTXn+AVt/nFpOvfxNvuTlVjKvvh5Y1NS2pmn
	 yNAtmhGFDunyIrQnGe/UOAWC/15NTFuzrSf40+v95dmklpHTd6Rp/huLDB66Z69tAv0qz
	 kwUeubHIcwQqHKxToj1VQxPO/gxJPerg8MeuvyjsGlxgZoyl8UB375+Yekpg8+s3oJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ysKh9Mgp;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=UdU0USyV;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F0B606A31F
	for <linux-nilfs@vger.kernel.org>; Sun,  6 Dec 2026 08:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F0B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ysKh9Mgp;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=UdU0USyV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544269;
	bh=BpotRI3d2adcHN1ua9Vb6D5JZkVD81QW1bXmaNnyYY0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ysKh9MgpdvAz6yz3kD5nNHF3QxS1hugb9BHEMzJmTp4UAli5D1Bw5zzN9PI80NwT8
	 xQ2BQ4CjksrBNJPMaTJCeFEEI8nQoLmGX+ig02eao6eCZQcM8YuwYIclwfkkPUoC+m
	 1pBoOcH60rXoURdfb4NpqvAbFsod+RRgk7O69CQXztguYyVlMyVMtxB5Fwrs8oI+Al
	 83r1gLrGORwo0cyHkmmeh31budrtMlZodun0+QkUXYNhWPD3Qu57nQCzeU9IW1949T
	 fiW6PrwGZLoY/GmJl8hPbi77+fLg0Jd8kw9MJNLEBI3PkdMFj+sj1pmKml5Ii/YgMm
	 l39WUUTRyTNRQ==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id arGFJYgATO2Kbx-NXRYUQg
  for <linux-nilfs@vger.kernel.org>;
  Sun, 06 Dec 2026 08:04:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544269; bh=BpotRI3d2adcHN1ua9Vb6D5JZkVD81QW1bXmaNnyYY0=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=UdU0USyVTiRDKGm2cl8GXYmQXGzTfb91pz+Obn8OBEbooW3bUTs3xwRw/LaL6WqKo
	 N1eDtw2G5lTy1UCZyNp/N5L7bfFSEWznTrJ6DdlHJQzpY7RfxUgzSdwUz1T2lCenIn
	 q91mm7ekimr9xZdljd0niPYqi1q/nXC8LWlymiPuPxCZ6I8iMBBuRDEw7LspkX1HXS
	 2s+IcgWnLiBO2rtb3BOA4uVCHbcYHxld+27jzfnSLIGc1aATdUI+LnjDNQjnd1Okre
	 9ewLFmCbDCbiAG/t/hTEf1I6MlIjr82PKLrbUlPUMLwgIk9JisErw1MobyAfji2hQ3
	 O6aRBElpeOwKA==
X-Session-ID: Dr9OIkYgRt6GL+h0nqAb7A
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: edYwFxMlFqJZ+Hm/Fo2w+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id Dr9OIkYgRt6GL+h0nqAb7A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:04:28 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>,
	linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nilfs2: validate segment summary sizes before recovery
Date: Sun,  6 Dec 2026 17:04:28 +0900
Message-ID: <179653694340.214440.15590580887677535982@skku.edu>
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
summary starts after the header and fits in the declared log. Document why
the lower header-size bound permits the historical format without ss_cno.

Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Fix the NIFLS kernel-doc typo and document the historical ss_cno lower
  bound before validating the segment summary size, as requested by
  Ryusuke Konishi.

v1: https://lore.kernel.org/all/179621427629.2668950.8242567196312880856@skku.edu/
Review reply: https://lore.kernel.org/all/179643157802.1720721.3384841973123776085@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/nilfs2/recovery.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
index c384325a57d0..f5e0d86abb0d 100644
--- a/fs/nilfs2/recovery.c
+++ b/fs/nilfs2/recovery.c
@@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector_t start_blocknr,
  * Return: 0 on success, or one of the following internal codes on failure:
  * * %NILFS_SEG_FAIL_MAGIC	    - Magic number mismatch.
  * * %NILFS_SEG_FAIL_SEQ	    - Sequence number mismatch.
- * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
+ * * %NILFS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of range.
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
 
@@ -234,6 +235,19 @@ static int nilfs_validate_log(struct the_nilfs *nilfs, u64 seg_seq,
 		/* This limits the number of blocks read in the CRC check */
 		goto out;
 
+	/*
+	 * Validate header and summary sizes.  Allow the header size down to
+	 * the offset of the ss_cno field for the earlier format lacking it.
+	 */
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
-- 
2.43.0

