Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588743;
	b=iZxDrn84twYMvDw1WD63/LuMMPC0WKD4lvP466XY+3Wb88JPMwhd7O9ZX2v3ERjZ/EZo
	 zc1pC1+nm8AiTVai4Siy6EuXMlCqFg6m8m9IUBuZb0fZreO+2tPZzccvjrg40yHkiKpCB
	 Wy4vYogs1TpSeWHft6ULqZ0uSiAZcaEqxW327ZLs/OKpemqPIHL8fCysY0vqFbM0CyWcD
	 eVZNdq5U+UVAi5jXxTPV4FV4lrDPxtzrwa4pd2jYDhqK78BZWEWUwje4/hB+/bGIsvtVN
	 aNR8S6x0VMQNnciuvWgtOde8/6qlf8BaHarUb+sFjSgxAoQK5T5eF5tAMRw0v5prHwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
	b=plxK1ANJkRXpzmDfbonXZwd7PCytwVn/7JrW6r+lwcvXckks2wpnErmZBnkLLUZlWIEC
	 58kmhdGMHEf5KvLcuznsea7oMQCF0zrrs/2s+cOm/cBgE/MF0QzmCuYsaDPx+jlx4nwrX
	 HBMhdtmxRnakhVAsi6spCpbyh7B7M/fMEBagAVtu0yIoBqeh9RPg/LKNs6DxdtS6Uu+Rt
	 h64Jyu4gHse0dhhGFA5ySnWZEsoVi2zo4/1srE3+ilh38qZ5JvRGYG9nMZiq1NP8EvTgO
	 YBF2+KwoOIOgHm6JShsf/HuMf72QSDYIQ7MVp1Fj+Kb48URXHjnQ2PlO50LnzM7ku3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184E9606A32E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184E9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b959916493so218767a91.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588742; x=1798193542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=q+5RuLNnw1IlxAuR+ZGWMJmlVv1x703gZ6HQgvS2oKs5TmSqZhRNqSzvxGW0M8iD+Y
         JcT/CRhVFoE0LYH0L+m6lBYIHqHVYmsJzgVLehIRBfs9H4QtzhAEjyVOvyixRHd5rTkS
         EY4xoSjBBmwAujy3NVhJ7mgXxkyd2yMt7iNVcImy5zudDUZ6F99iERQ3um5x21n5i9j2
         2mFxMP1IUIy3HQvRL8wlZ3X4gvzt7B7PjN3RT8moHl01AzIC9RRZ+LdLCaMmNvUxgNyG
         jZj6UrmFSM3OlEDSJEkrml0Sd8BaDPIPaxXGaXd33YZ0UB+MR54H+CWOdzTeVmpSJDXG
         cNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588742; x=1798193542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=sGn18hC4869yiNiC8sSBvFPBImYASDgXOdwhNKpsEzjR1r6TaY+LqshWiDGsx34TUd
         qB2NvUwHqb1f7q7KQJuNlmcZzoaKu1/cllZa+8conaMjdrEtkr4T9c5RW4nFZyKCIp5F
         qs/CVOFUiQiEM+RrnfWdOtW7qn6yDaU7lxCEzfik6s0+IpHZoisOvXdRtx5BtbyH/qQJ
         8KBrDBExTfnLWYDKoHD6Ka1LeG7Jzaye2GWuB5UgePMHiND8bpd6JmdcAE4ZfhFTlahx
         6Kn/RauJIM9syk4828wfzlyO7CnT7j3vBtBU9QOBJsoAg9pOAP9/7Jd61/zVwkTxBDPQ
         kFwA==
X-Forwarded-Encrypted: i=1; AL+hErG/jbIx34EVJyVyw5NzX8Ds92BD6mtR5vGD6tCyZEHBA/odjnxO+utZdOT1FL7JTn7/PRB6K+UD3e6bYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgdl6+/e0XifBV0PaHr+UdHpJHU04rM/wTrzqSH56DMmW/dYvj
	1VEbeFhV4T0B7U9LOaCW8mJwolbxG8RaNBpmHvK/A4AoH0iCUV6Ezo53
X-Gm-Gg: AZFdTZe5fwBoia9cQ7n13SuP9j3++7q7nx3XWs+S2Gby8UE5QqORE0JZ8mmr2HmfrIf
	Q+8vQ9qbjV79dE7TbFIM6aH+bfE9chKbDzwDTSNb3HNe22gTC/dG01J1fzj/IuTKRcO9tzONGnp
	w7b4ALo0N3qXnfCxYlsnk5692p6xAkncfsy37yEKacAXuolJ53QI65u3Ndr+zlSeJqRDOygLOW2
	yVLiy4tisJfqUmlWHtt8WfV7vjS7uT+tHEtKVrYlPCFpJeoOqCI/29W8oFl/pcEoKuDC+1N6nSi
	psi6wvITp6Pvz4ZhaVyGM6ZFAU5hPNYGdwXU9TN5/P4+25IhZc+p18xQtpSX4bja8kAUrYcAz6K
	zwpNnAd8Qd/O4lg9dK4cXFtcFKVwdnDfeFdQFeeyC5yGScuF2z5oDNg/5ySSGNVHT0jaKhNQPkc
	h7N3wdT7w1BT1T6c5xeMxCrrM6KY3/uJqfyQ1JCSjyEJzhDwj8pYmxb14udJgnSTciFr1qWnQTd
	qjjDwQ8S+X82jbnlSxH3IWHCEQMe69WkhOZ8WYC8IcuOgcc1btCMTOLurasDSNQ3AO99byNbhmA
	bOG+/wO6V41Kpsll7DNeggQYpQJTSJA4H1DDPee6oQj+nAr8w8Ajcb7dFH/HYrbXKumM+1tabzV
	qQSBHbhL4X48WqCrXlbyE3U6qVFhoH7qjv2xx
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5927731a91.5.1797588742298;
        Fri, 18 Dec 2026 02:12:22 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:21 -0800 (PST)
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
Subject: [PATCH 00/11] fs: report the direct I/O alignment of simple block based file systems
Date: Fri, 18 Dec 2026 18:11:51 +0800
Message-ID: <20261218101202.241119-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Only a few file systems report STATX_DIOALIGN. Kernel users that do
direct I/O to a file need it: loop and zloop fall back to the limits of
sb->s_bdev when a file system doesn't report it, and the NVMe target
needs it to use direct I/O only for commands that meet it [1].
Christoph asked for a generic STATX_DIOALIGN, wired up to the simple
block based file systems, instead of another copy of that fallback [2].

Patch 1 adds generic_fill_statx_dioalign(). It reports the limits of
sb->s_bdev: the logical block size for file offsets, and for memory the
DMA alignment of the device, as iomap_dio_rw() checks. Files with
->direct_IO go through __blockdev_direct_IO(), which checks memory
against the logical block size, so they get that for memory too.

Patches 2-11 use it in ten block based file systems that do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2 and udf. ntfs3 reports its own alignment instead,
which can be larger than the logical block size. affs, hfs, jfs, nilfs2
and udf get a ->getattr for regular files.

loop and zloop keep their fallback for now: btrfs, gfs2, ocfs2 and
zonefs have rules of their own and don't report STATX_DIOALIGN either.

Tested on arm64 in a virtme-ng guest with KASAN and lockdep, on Linus'
master 93204efc930b with and without the series. Each file system on
two memory backed null_blk devices with a dma_alignment of 1, one with
512-byte and one with 4096-byte logical blocks; hfs doesn't mount on
the second. On a 1 MiB file: statx, then an O_DIRECT write and read of
8 KiB, each compared with a buffered read, with

  A: buffer and file offset aligned to what the series reports
  B: buffer aligned to half of dio_mem_align
  C: file offset aligned to half of dio_offset_align

Without the series no file reports STATX_DIOALIGN. With it, all 17
report what they should:

  exfat, ext2, nilfs2: 2 for memory, the logical block size for offsets
  fat, hfs, hfsplus, jfs, ntfs3, udf: the logical block size for both

Directories don't report it. A works, apart from one read below. B and
C fail with EINVAL, except where the file system turns direct I/O into
buffered I/O: all of B and C on ntfs3, their writes on ext2, and every
write on nilfs2. With the page cache dropped before each I/O, fincore
after it shows no page of the file cached for A, except the nilfs2
writes, and cached pages for what ntfs3 and nilfs2 turned into buffered
I/O. Each O_DIRECT result is the same with and without the series, and
dmesg has no warnings.

The read in A on nilfs2 on the 4096-byte device returns zeros in the
last 2 bytes of each 4 KiB, with and without the series. That comes
from null_blk: with 4096-byte blocks it marks only the first sector of
each block it writes, and returns zeros for a read that starts at
another sector. The same read straight from the device does the same.
I'll look into null_blk separately.

affs is only built: Ubuntu has no mkfs for it, so the OFS check in
patch 2 is not tested.

W=1 builds of the changed objects have no warnings with gcc 15.2 for
arm64 and clang 21.1 for x86_64. The series also applies to
next-20261217, where the arm64 W=1 build has no warnings either.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote these
patches and this cover letter, and ran the tests above, after I asked
it to do what Christoph asked for in [2]. I reviewed them.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261218075851.GA12127@lst.de

Chung-Wei Lan (11):
  fs: add generic_fill_statx_dioalign()
  affs: report the direct I/O alignment
  exfat: report the direct I/O alignment
  ext2: report the direct I/O alignment
  fat: report the direct I/O alignment
  hfs: report the direct I/O alignment
  hfsplus: report the direct I/O alignment
  jfs: report the direct I/O alignment
  nilfs2: report the direct I/O alignment
  ntfs3: report the direct I/O alignment
  udf: report the direct I/O alignment

 fs/affs/file.c     | 14 ++++++++++++++
 fs/exfat/file.c    |  1 +
 fs/ext2/inode.c    |  1 +
 fs/fat/file.c      |  1 +
 fs/hfs/inode.c     | 12 ++++++++++++
 fs/hfsplus/inode.c |  1 +
 fs/jfs/file.c      | 12 ++++++++++++
 fs/nilfs2/file.c   | 12 ++++++++++++
 fs/ntfs3/file.c    | 17 +++++++++++++++++
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 fs/udf/file.c      | 12 ++++++++++++
 include/linux/fs.h |  2 ++
 12 files changed, 115 insertions(+)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.53.0

