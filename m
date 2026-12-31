Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683302;
	b=Hqlbj7VWtZGUJtaFSbgWflbMXyEqM49E+JNP3eprMOuGKEW3wY2MFO6aQ61PmwzDb7E6
	 MkKiYap7Mtuv/eDzuOkLH5Fa3GqFszMl2O9osKGGNe8czLcQfJ0pJZrXgJaj7j7xMU/5o
	 wGfVDueuhmfo8Xgg0imDLT9rHFL8NLsT/7i0FO4IJcJsF3txYNKuuBhaDS+Nbm7KRyvXV
	 FkwYFkJHgDrPbHfaGKxdJQyHmrfLxbQ2fsaAmix9L/P2MXY4mw+PwFRX4GMnMCWFaM4te
	 wOADiQSvNcJXyIM0ST45wIZ+dkO7hdW4ca7E+ke8FCWDMFyWO2fhFSgowCAuRpWIy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TOklV1Hcx4oo/AMF36YYe7eZTLn1bDhQ07dkwhY+peo=;
	b=qmrMxtO2lEjkQ58kzVxxNRYvq91L9/ZycU2kfxT6zfpnXNeF14mNAXHN27wz0z5GIpOM
	 w52qyoOsnWBfVfAxj9DYY2MlO46HVPiDRLAky/hDJurzc9t5MFhvMaRz1FVx1HLK61CU2
	 2Ou4eBYqc6kZZ3fc5Dwo+Ft6sqBpTpmOh5+vd68UeGTiA5Fi3oUHgLu6VtfEXcLVPKrqF
	 xzu/eB2r6Oe6QFudiw+jbcmHRDG/HV/dxoYfBv79BFEIWNo5+7ov7fLAf9+bbeGWN+v4v
	 GYARI2slWKzwAW2dC+K8QozsrSzomdNEjmVJvYCXRBqaSMRCISvH12ctapyL/zU53FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="KUD/imRn";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CA1606A6A6
	for <linux-nilfs@vger.kernel.org>; Thu, 31 Dec 2026 02:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CA1606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KUD/imRn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TO
	klV1Hcx4oo/AMF36YYe7eZTLn1bDhQ07dkwhY+peo=; b=KUD/imRn5wxQ5BriDz
	9Z7wkjc8tBqCj5/IK21Id6YaEaG51Z7PNBnHfcNklFdxe/3q5i5MyhhVP5+/32NW
	WTWF5dvHsx6/vrM9ouLW/ZOqh5pl3Zk0wCbaV5/wDOEIqfKrjoDV/YPIDx38bKZ7
	X+/U/k5VqJa5ZCymWdFA3YAZk=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD39_iIujVrUJ6pSw--.60429S2;
	Thu, 31 Dec 2026 10:14:33 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: konishi.ryusuke@gmail.com
Cc: slava@dubeyko.com,
	linux-nilfs@vger.kernel.org
Subject: [PATCH] nilfs2: bound data-sync summary record counts
Date: Thu, 31 Dec 2026 02:14:32 +0000
Message-Id: <20261231021432.1002284-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD39_iIujVrUJ6pSw--.60429S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr1kKFyUZryrWrWUGr18uFg_yoW5tw47pF
	W3Kw13Krn5ta1xW3WDta1DXr1fK3s7JF1DWwnrG343tr98tF17ZF4Utryjv3W3tr1kCryF
	qa4YqFWagryjqw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UBBTOUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qn4B2s1uolt2AAA3f

nilfs_validate_log() validates the total segment-summary size, but
nilfs_scan_dsync_log() follows ss_nfinfo and the finfo block counts without
checking that the corresponding finfo and binfo records fit within
ss_sumbytes. Recovery can therefore interpret bytes outside the declared
summary as records and build an unbounded recovery list.

Track the summary bytes consumed by each finfo and its binfo records, and
reject counts that exceed the remaining declared summary before reading
those records. Initialize the buffer pointer for early error exits.

Fixes: 0f3e1c7f23f8 ("nilfs2: recovery functions")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: A CRC-valid malformed data-sync log exhausted memory and panicked
the baseline QEMU guest during mount recovery. The patched kernel rejected
the record with -EINVAL and mounted a valid control image, salvaging its
data block. Both the summary CRC and full-log CRC were checked by the image
builder before each run.

Reproduction material: https://gist.github.com/shaos26/8bc4b26cd37e8d324d62f52bd4d38804

 fs/nilfs2/recovery.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
index f5e0d86abb0d4..4293a67ff2d16 100644
--- a/fs/nilfs2/recovery.c
+++ b/fs/nilfs2/recovery.c
@@ -336,7 +336,7 @@ static void nilfs_skip_summary_info(struct the_nilfs *nilfs,
  *
  * Return: 0 on success, or one of the following negative error codes on
  * failure:
- * * %-EINVAL	- Invalid block counts in a file information entry.
+ * * %-EINVAL	- Invalid summary extents or file information block counts.
  * * %-EIO	- I/O error.
  * * %-ENOMEM	- Insufficient memory available.
  */
@@ -344,9 +344,9 @@ static int nilfs_scan_dsync_log(struct the_nilfs *nilfs, sector_t start_blocknr,
 				struct nilfs_segment_summary *sum,
 				struct list_head *head)
 {
-	struct buffer_head *bh;
+	struct buffer_head *bh = NULL;
 	unsigned int offset;
-	u32 nfinfo, sumbytes;
+	u32 nfinfo, sumbytes, summary_offset;
 	sector_t blocknr;
 	u64 ino;
 	int err = -EIO;
@@ -356,6 +356,12 @@ static int nilfs_scan_dsync_log(struct the_nilfs *nilfs, sector_t start_blocknr,
 		return 0;
 
 	sumbytes = le32_to_cpu(sum->ss_sumbytes);
+	summary_offset = le16_to_cpu(sum->ss_bytes);
+	if (summary_offset > sumbytes ||
+	    nfinfo > (sumbytes - summary_offset) / sizeof(struct nilfs_finfo)) {
+		err = -EINVAL;
+		goto out;
+	}
 	blocknr = start_blocknr + DIV_ROUND_UP(sumbytes, nilfs->ns_blocksize);
 	bh = __bread(nilfs->ns_bdev, start_blocknr, nilfs->ns_blocksize);
 	if (unlikely(!bh))
@@ -370,6 +376,7 @@ static int nilfs_scan_dsync_log(struct the_nilfs *nilfs, sector_t start_blocknr,
 						sizeof(*finfo));
 		if (unlikely(!finfo))
 			goto out;
+		summary_offset += sizeof(*finfo);
 
 		ino = le64_to_cpu(finfo->fi_ino);
 		nblocks = le32_to_cpu(finfo->fi_nblocks);
@@ -379,6 +386,17 @@ static int nilfs_scan_dsync_log(struct the_nilfs *nilfs, sector_t start_blocknr,
 			goto out;
 		}
 		nnodeblk = nblocks - ndatablk;
+		if (ndatablk > (sumbytes - summary_offset) /
+							 sizeof(struct nilfs_binfo_v)) {
+			err = -EINVAL;
+			goto out;
+		}
+		summary_offset += ndatablk * sizeof(struct nilfs_binfo_v);
+		if (nnodeblk > (sumbytes - summary_offset) / sizeof(__le64)) {
+			err = -EINVAL;
+			goto out;
+		}
+		summary_offset += nnodeblk * sizeof(__le64);
 
 		while (ndatablk-- > 0) {
 			struct nilfs_recovery_block *rb;
-- 
2.34.1

