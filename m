Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589003;
	b=1CHy/4cRRobFLBzExFrSpi9pMoe/KtI090n6iWYP/TQqw0Qp6j8AuDQ4H/i6wrJKHhmy
	 qSVvC+FZ+TWWIWD5wQsjssP5PP6zanQrtE2JHOn9uetAmUVw5PKt5J+fB2qYQTn8QX3LO
	 Vjbqi/g/CbjmqOzXbC66bDlxJPh7miYyQkEx/KFORKsR1Rn1lAclCcPSA9KZ0Mw/2NE2J
	 3tVDbIohnYRzPsUxmrz5JRf7WKtHzNbdsFtrBEjhh8Yx2EVIynjH3Yrg6XjiO2cZFGjqD
	 6LdrbAx92GHbyi0Daat6BeSorh2BPlS6FJfpPmPdOwpeJrEfekbll5TkYoDJ9cpDc/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
	b=uOTcfP8LZXDO2W+AiIUpz1Q2lPq/n64yS4u6oaYPW63Zr32dCTeVescHOSa2gPmdYgP8
	 9qZozNi1uzG6TjEwo3Cb/LsqgbKGfb38Lb8kh7K0qqgkl0cMTqwTJqA4onf2r3r2pjmhc
	 MOmGdog6xNVHIHs6o3N1xjWbO7s7IX1WnbWS1NTBP46keV74ALUqnJEfPS34z18PN/iHi
	 /txkrKMT4n9aZJ5kCGaliG9qVkOoQ9bEEhbfDMBUxSIlPTW3PP00hbYv04Og1P3xAYNP9
	 s0Bb2/2YIqXOmUUWEaZbA/oGEnyFIM3AKn3ZrVjt5ZKzXeojeFYoUBt6u2tLJenygqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E53606A332
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E53606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3f88b84feso62882a12.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589002; x=1798193802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=LQUHYggoCuGuqDMczpSm/pAXQnZVkdSFOh9qJTTs5UTrbEdQY+4YkTBFA1qpzokyEI
         UJrRFxa2fyOmAE8O3XkbyPmSZX4PTEEFY2UTggRD+mpXRxfn4hsOs4RX/1nNMX+ErEsK
         Q115iAi7lIh0EvrwtEQxENTfdOVk5z341RX5pQz0YWTvFCy8x5JwP0GbLhejSAqhfH0g
         81TkQTDHhNPrJUWwc3tr2G1nsGliAXMujGeXzWZYbI+PuXqvQiV0nIGffq8YMkBiCKiZ
         AUZMxovCGDm6sCgv4NjtclCSTrDHbBGS2lnTBp2C71QAN0Sfk6uTVoQRbs3Jx2D3ybiR
         nd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589002; x=1798193802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=lqm+Y2Yrjm3XOHNikmrc4JujPYzXbndQbQu98yusY+TR9lkl+B4bJE9Fz09Dg1DehJ
         mFnjfu7NxOMIaW1hcIIdOL/QY71bwyr96CIPMcjwKXnRXKpQR39i43FGpGJLRvNyGwQt
         i6vJN9eDbQpntqHoIvcgd8CPcF9U8Hf7WdwH0jztDaxcBIA12fiVxdcwLxDqSkMlv2k5
         2WU3Tm6tOLPlj31uwZgczklBrKhom1XNcGCIRFU28/DLlGVNj6a4Uo7h2Xc1BYhT+rqd
         O/X5nOV72ToaX8cz7qgn69J15Lf6MGONtbYTmbI0aGqecPmEckfzDR7nuU9qqiJ4Vk41
         PF5w==
X-Forwarded-Encrypted: i=1; AL+hErGllA35BwYrgnljbYhire3WymqIMINVvujbRVq7jEghEkX4ipF3JINWVj10ug6p2387wlqO3bxroPYE6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uERudOJu5f4v0awdIufQKAeawngPR8EjWXA3uhCFXxtXYqNbLXA
	FeSDCc1mBobdlsU+D6HrS8kkFZDxgbZWc1z5l8HL5NP9UpcJhmFBa280
X-Gm-Gg: AZFdTZd/W+VwdLpdxs1CeLfWi6xLXe8GK5RPcPoDSrg4i0oQY1bFgC9rymDXdsueqhf
	d9qa9cpLhbJ/BihrV2muKNAkPjCdJYQl0YMsISRbW4Oj7xQ8jBftA5VKvSUGFELvtj7jFeH3mLo
	zzx1lPHqh6jFPRCvm4mW3empO2VsMg3Xea8YxpoXF5DjQ/V+d3ZzTvOvG+Gzw1J8UHELvwsQy+P
	MLKvzxASR7kERK2/dU6U2CNn8RTYjh8KdnTsvSfvRQD9qvuaETmgC0DJPCiWaUOjcFOeaY8h5xx
	xohQCAUaou5H1bLXxneK0Y4vMX1veXS+jXCGeMCTCR63BXw0+UrSfLbNzT42hZUM/8OlkfYWcXj
	tBFVFbrlpxxlljUVrL9PlV1TaHgU9nReCuFiiEu7fPJBvdTBZqs3NYy0rsQ9xthcQe1rAwWdSwF
	R7NO9T0DPDEElhmxFTK+bKusmSnzIcZ2ci06M1snom69gCV17oJPc7dTK28mImUFQuvDWrTngCS
	z1nO5wKNeHl6wvPSJrVYpVr/ePEZ9u3i78mRxr577znzyuzLbt62BBZ0sIufJPZWo+UhoVph9U2
	vlzowhjz3R6W0Gsjrq49Nv6tSf8ZtijiMlM2bvhegG/Ya03lrf6Kqy8nEqoymw60Eo6eZD2cuRp
	Cbi0CyCusNcQT5t96eWYo1c1+l7Sif5ciJ/Jk
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr6645105a91.6.1797589001586;
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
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
Subject: [PATCH 08/11] jfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:59 +0800
Message-ID: <20261218101202.241119-9-zwwe1f@gmail.com>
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

jfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/jfs/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 2f5bb79c0591..23628e5aee38 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -131,9 +131,21 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return rc;
 }
 
+static int jfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations jfs_file_inode_operations = {
 	.listxattr	= jfs_listxattr,
 	.setattr	= jfs_setattr,
+	.getattr	= jfs_getattr,
 	.fileattr_get	= jfs_fileattr_get,
 	.fileattr_set	= jfs_fileattr_set,
 #ifdef CONFIG_JFS_POSIX_ACL
-- 
2.53.0

