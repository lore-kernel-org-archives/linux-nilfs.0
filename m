Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589016;
	b=wCS45tgKoA4Ba8ltTcqUelN6WW9cUBXZlOOANj7UqA3irzqGXWTO4vEUSysAH8c6CUcG
	 He9pSYR9Fl+cTE1wuZclUD73wxc7NNEL/ZkCpUTol0/GTFGPwUO2X3NiJns+cSCirsvfN
	 wZ/0VmzKm0akY5gXJCmZHUAgU4WhEWi2WgXgZ53W2mDZvRw/n3IyakfNYV3G6qfuVBNO7
	 ZhTSA/46cJl+rdU94fqFz/vu6JdqVcj2Afp4KBcKPuW1YHPDz91IoZ98t6dFagIGURPmK
	 HNwYLAzZR1HxIp+29MLMJfeQMYZWZFzzRTenKv7E6LMRdT6XQtwCaD01HPrCNzRV90Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=mZCcxeEWF9Cv2ptWQRx7hVwLJD1E7CHXA99CarTdfBdiWGrKo66fvX40Tb5rvJ+d7SIf
	 uhYHgdcnPS91gDK3tywOOfTg9oN2xXBjY2FGkFWlgEJLjNm7ILxOFOBnBfMstGA3ADQGU
	 mQUpDKqnLH7WLoEPN7uq/W3oghR2MOPy2N/EOGqlQH8lig7JX2sLJeIHEYp9oH0OL25hS
	 8OBMZxbHcbnQZqOGAPx54SwcLn5V4oGPM/IOtWJXtm8eikBZhLf9X02WwrfVaa7G5iqVY
	 vun5jfQSz/6hXgPFJmvC7PN/CEXflU7gjneuAs300cEeXKXihgXnmiHiM36J8u0JjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D83A606A33B
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D83A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f45de3b78eso3720735ad.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=zzU7auYZDR/3zAenMpaoF42XJRHE99xQOlzJ+vzDzb8nG5GD+mcZ67mb3csJ3EgPs6
         4M+FdhHC53TH8lcGTvYWRqr7PeMn/R+zG0dNzx5xbx+y+6jaASsL7+fMX5PKIouFkBKe
         Qdu18Dgvn61K7aRC4wlBtMwD2J8c1pTv5PM4fL19oUqBj+SHSCM5sTTc9YzCdw1201Z5
         1PT3zgY7ZiiXGCtLsIOwPF+3nV9EQSb0dpO3DYyQjhzDefk3YQPd/WNErZ4xpEwov9zO
         ON6ufdPGW3NOxaxgzsB8LPLKqD2DCqtqZd1Mud2KK7lrq8+PIOCcJjX92WGYqe6FAlXJ
         uvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=z3fz35nxTYvNGQl38Ly185tNlmKrzs33U66boGI0oHzDvGPdb4Dju5QEMkpBWok3/y
         kBatRt45uqQwCMVdx0/t4DL5Spb4M/687OZC9juLmqAhoHY3C1FkhuzB85Qk8nbZWGMs
         5DhCdf1H6qcb2IKQ2/jH9pZnH/snFqPums8nWSyEJkKPnqorghGMMUs0zAcCm4UJNK0I
         635fZjyken939n4V/mloQFv1sUl/a/Z1kLCRJZm5VXoMVnfl0A/2nuPKerPPhYA28e3A
         6G4PMS9z4VGCL5hYqYWOVyYscuHEDRh6+fBCTfjvs0qR6RosvnySl3kNm42I+nCyKkGc
         bo4A==
X-Forwarded-Encrypted: i=1; AL+hErH7yay6UNoaj9MFrHy5q1iYp7BimAyxca+xrK5Y11ainxNtUxfxBSxZjLBSW96ytikcjBP7XoWPpnzKOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0DvwTiFfO16MbMFYM8bXAbzyvoABxuVNYZ9Twb1kHDCG/B+Bp
	L/RCIYNuEj4hqPOiG39bXev9M4iByX8ABmFfya184nqicYPMqhjT3GYY
X-Gm-Gg: AZFdTZfFPC/ZqUH2gLaNNYWIIR+VYwT+Nn9x6MAHwpuPFnXXTL85OoS+s7CmVoNlH3x
	71J3uLqLMEp/tLlMgtioBCzL1LDAkYodDDLcFhuDSf1W/hPpK0mg6ol5nDV3lyp3bUNM/FGFkuV
	WCCT5mRdy8bKgTnZLz/Pp3EsiD+mCS/SjgSOSR+sPOhmRG4D62YnKm8x2xPok3LbsyDrEaUvKJQ
	Wgnm5lvziiEoMjZHfwFkUXI0oUIPrTvuZKAreL8JBvKvoqmEplZwzpNf8Bd3u/Du8WTYkiSfMlX
	oG1/t3pLuEYbtzQZWClMatmcoN3ppr0DwYLw+64LdvV3L3sADJPEf41MNBzBZRyNRss1HZSsjDD
	IJUyLDEinjCmO6/D1DnTUjl8k1dink9r5uJFtghzJKnkVbUBlTQD6FtfOFOMNpaSuq9ayWi0q1e
	11zA5QpoOzgsGsZcs60mJrhks+hG6IgrL/Zkw1qYnwIYfz9YxQu62cibI2mAW1RDOrLwGsNlL/3
	Hejf8HCw5hTXUgtHfYOhv9GfnPtcf0NcL06OOxNGCUR0djedoISlTA0SZ1RkdGzlL03sBEvLNW2
	xtkMN6UFGUVTIeK+k6TF79auiFx8Doh95uLHXYf2jWMDErsaLhyRo2RzV+TYfF4NPukYZMdlO7B
	Vh0Xog8bLkD4YVzbQRaEM5zlYggEpevPsMUEp
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

