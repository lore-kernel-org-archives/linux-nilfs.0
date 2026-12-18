Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=XEqCFN8vY5xN+agykHUAwbcX59BDhsB41USCdv+NrFGRpKHjFiHyePRX/VIAjQA7vWbl
	 /tECUnmiyBotJnQuuOTWAxtVkSS18Td7TQVJcH/4mjasJV+wBaaOce++XYGh6JqaEkhKC
	 DcvE0vUzWosfVOG5THWmHFdJZP1CzVH3Aak8ye9hV6OzqY7Q9H/rPJfrljRC64nx7YiGq
	 HZQzjppw145xw/CUjVQOcQwOa3MUMtYsujWT7dGnH9n0LNb0iWQ61oFS4gF1MCF0t7J7E
	 qiXwJBz8xlfquP0QkgDD6x4WoqusBKkGdEIiRqgxHtdvKJoVDFIodgL9nbVYMA2pRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=PnI4h92iMLJcqUnWh7kj/k64XRb+gMDROr0eJirQFwmUxY9jYXl++HSORzSr29Um8O+h
	 Ox1aXKOwS/TBNIih5XUPVaE7T6pbc+GXbkLGf8WbLxTcqkLWXGh29416FRpBj6yGVHOHy
	 KyzLyaKSR6mMtN6wpRnvVoC3H70Xhdx6d6l4aw8yqUVH9Z6seufhA6TE9IqSK5qnph/sr
	 kBLYUYZUA14mzWN4F8ajohIE5PPUxl+Uu2itkcLUzWUJYCNucxDZGPXc7j/aQDBM8SvSE
	 wShlhKzPJcF4uN+LvcI54y4EVs9/BdISakbunPsWlduQdFWO4a+q5oorAjUQvmbyfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEBB606A333
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEBB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f45de3b78eso3719855ad.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=M7wWoGRforX3SGLW6KRcFkk9eob2m03cGBMoY5rf776Vgr4GkAaaQwdXE+SKwB8RBJ
         R9AqgxNjG6W4sWmtViRP+W9U36WjLCLQZ5t1OAamEONx+4hJyR0oxwONoVv52Sey4MCl
         ze2QBXOiwt3V+EGZnqa2Cv4mr0g+QXn1pVBWfpmD8/lBqdTPRDd/DsWL84+kmGgfqO3b
         g6NpQ/SFZi4EJcfSY4XK8aTw3lz9/EvBb8YrCtBPX0Izu55jn6GIi+Q/1IJLkJkbKwGK
         4mryXU2tHJ7StRSF02T5e4V5Ma7UsKrQ0LBkT7ZaCBdRBoebHUWGCWR8yajQp5tQxLY6
         oAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=SAa7bOE97puDFkDh66AwYOTagT5DCUGDNWxtW/P5BM+BiCpmaASFRiuI51zq2E5NJo
         f1vMsL/KjjROq9an/8CFCaHCPG6DPcFG8GH0Mv8UCI/A+C+gmmrbAFiS523DKceL95oa
         rCF1ZD64z0mPi4ZguOGZoVgyAyJF1qz+uqZXFrDf1+I/sIJ3NJr5YkozMHPCfkS5G+90
         fGKsQPL4638QwoLjSLxk8vqHVNrtaCigbDsLyQ6zH/e809ed6XdFQbJB4qvYn8RqgBQ0
         QDHNwp09dY4gTC3wrHM5YTwSOGPW1gT6bUfKCqa/C42fodBGwGebsCNF2YQIYZl/HeC5
         lv6g==
X-Forwarded-Encrypted: i=1; AL+hErG3VVjBCWUldJ1m31CSGFocFlicdvFvDykmUGx9D7y/W6jBkHWjde/K2twskDa0FyMxNghyoaovJ6fqnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFevIq7jP9BUOtOCMRNU39joqh2ExyOlpnXbSGOolVALBb/05by
	4MMeRPhmccFqd2zttaiIRE8uAc4Toa3THE1IwATiUlI0gYOZ6v7/5Bfo
X-Gm-Gg: AZFdTZfozYARyIGYM2lofmi2QhV3Z+lXYj7tWX84dGCDDH6N+cEEAz0beWsPRlhI6Lh
	gxV1MyZCRHlXqv4u6QUpuamdNShmW81VFagNa9o4HkN6D3IZ8/uQ818mIsqlidcXHXg5bD1bDWZ
	EXH+GEm4kdgjqzggclB5A3vQKJB25sh8S8/p3skYUuJDSeG5DFtpzJgPWg8LSle9BmoEJ0few2P
	FdR1Rx2ZZ8xEM10IG+wk4Lmn/GA/ZFfHAdA1Gy/b0VLxOzxNIrQ+w9LJXsN87uQ1UkKcaG4DTJZ
	6MJMXKO/BbcYmwWAmFth4t+omsffrRauVrGGMaGz8fbD6JsvACrNxSL/1SBWDvpm5A05e/CAafz
	jT42S3zBMry7IRWcNNxsWKizhq+uT1GEGKGBTGhhI9ONEcqSgvGuqypSXkd/nrzH3uWSQLH2chC
	pyPJ3NFssZRN1rzL6cbT6g9b6sQztz0NlWJFbboXXIOQBIi5ysXf2QXjgEXHHeghORT4X/pLNN3
	2CHxuGHOoZglnOzKMiTAP6JqM+SnBo4l7MgH3aZV+t1H79N+9a2FGNT+L7uep9FLB+kkGjy8xrQ
	WBsYPMx86JfvQMKt6fk/kCaRX8PXDtY1aMc7lpodH0LwB3aJ4JvUz4jBCu2tO5o0Gn66YGYyqWs
	pCF6bb/tqL2cPVHKz0STtA4vteFbe0hB3RObF
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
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
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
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

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

