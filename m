Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589021;
	b=R4+FSFCrQ20m9741D0RV7Z8qP7igkIv9wv82QCKh7W5w20if0/nmbx+ybaqVwx7+eJdE
	 4NQ0oBJvOSXQ/K04Bl/hhcWx1MqXqYlI6gOofnphoR3iPxdIj1BdhFfw8C/X5mxOlLII/
	 xGmbKWxyJgH6/UqG9vD/J82FnLtKHjELdyail8/tEFexarXZrzUj8U9gHOrC+YtDmdT9A
	 cbG4AG8LauFFzMgvNHczhkZp6f8rw5MH73L/OyhycbJhunHUVjc2uZz78F/hKP+2Uy7ce
	 KP/GguARqHsU70iWMMWiE8+TsUlve+RHu5cbn3a9EJhQJ+HYg4DPhqfAZ40BVbfQ4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=kKY7M+mQ3QUs4aRqgcky4NF1E4g86V06/xw5UwYflnmEGhrRL34ra7T6FbtxBPCnhdGc
	 l07A0+hUlbbA3HvabAgWTXGqKXmZgkL0trFG2lUE/FVRv8eV48aRuAZEPVomMXuMRpdwP
	 YI3zcWFXUjq7nXalOvikiKr2c7U0CyczryD8HmBnMPDPh9xaiJ0VhO4TyYWXQ+d0cGu+b
	 6Jj7aKpwbNM9j9w2shCleBZDr9lduUf5ZrhfQjyP16H+yP28sT1DA+oJ16vUTYhvk9AEj
	 fnpE9MgpSS61PB72vE7SHPThy4dC26cuhQR0v+BBMAyf2uEXNlptdwe7sEQ0lp2EP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/L2EBUW";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95250606A32D
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95250606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/L2EBUW
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0b8a221acso1556715ad.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=T/L2EBUWEAV1jNArHO1VwvzbWeNkq5ivtm4hwE3Gt2gLtwvPBqQtywXf0+m9z0qlbW
         hQ2crrws+WRu/zpn6uTptIg/saUHxWT6h95lEodDiuDT6hD7QVs2S3QKvx57QteQ/EzR
         GzQ+wpyaxVKpGBrAmFEwOF6GT0A72aURN/IQPXvQwef/+WZYjSVudTQdJtWSqIv4ubDG
         3eweQMu1N6ML5/ktspN5ksZ1paL5Swn/sjcMjNE9TCyZcJcLm+r51gyaVCM5UHXKJPqu
         6m1NGXlk/BcKax+YTF0zR+Wuq/xVH/OPkxxqdIXYbsXsjLwSNVMdR0gz4ga1rnk9Ix+d
         Pjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=p0FwQ0jKVa5OHagm+026sPZRRtwrDxXIyETewa2sU0nif0cs77mA+VwhHi7txbVr2n
         g550vCt/etYdssnEJXMR2W+7wKNQojDnJuDKckoFDJwrfUfhifVaFajvmnknMoINvST9
         exxwYpYGsjbp2hrnZl+R1pkZMeo6F+rxFwaeN3yW2tf7arWBSkaH7XYz09QjcsT1vy9z
         0eLPK87SeJMJBsSzsp8elcweaF6TRsX5ren4cqf1IAqGb4+6dz5oZ2wlIlo/5o3jtxI7
         cMaDvJDnNeFOeiBgXdtJxCDt33hWbKR68isg6Nx0ytx/r5LbybaBLEO8rOX4Lo/YI0Kz
         /AWw==
X-Forwarded-Encrypted: i=1; AL+hErHQFcvw2IgV1TboWv2U4F9lxd31G/ipDId9qAJbwyW9cHaveI6o4XND/jlqSishZv6wvUSpMDBPO02uCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdsHiIeV1TVTbrkjeQnPcMQK6dMmeRejVmwz3G1w2xu7uPBfe8
	3rnwhdrKvkyaedRzTS7vJLavbZQh7Kkaqn45TcFFR/g0JnHMOIfQqRNu
X-Gm-Gg: AZFdTZcFNx8aSLI03Zuwp8EZZO91FZ5IfPGFJn97WHdaWFK4wf+wb71hsPXV2RqgO2k
	iLePHF2KQHsUUB5GBR6ljkpAETALIrgXedhQ3Dm0KjsGKmyuGhukXSBRXMS8hXWHvu2Xy3GXXTf
	VEV9UK/c8pPGE03IovATvvLuynmItxgyBWXCNutmKO7n7TvL3tkXiw1osq0gk/t7icDPLeXJ8tk
	C0y1SJsknRR/kQWxEJBpByUGex+g+pL0xxbvKuZUn98W3n9HvuMmpkYgvtrNLgHTPPwoqQ41EaC
	A1WwTcb6lGcDsCTnOWyFyK93kS23BQGBhM9nZxL94mH8kRUZ0ej8yboN3iDwgX6tZto9b5FwEJz
	7pVKCfOiN0JQGPkNIt4VLpvXy63r2JvxoN8CtH2pyd8NHF6nBAOpyzkWaJNMM7Y6vOYZTNsAKx3
	D6jpmOX0L3d3+/nbbF0BQTq5Oj6Tn0sa7bnY+s8vMTvORcZheaMlCX8q9ljjH1/Y9e7jF0cHYts
	YYhN6sj63e6Y4FsXb2tB9IEYXikUYfwRnbLiCaMsP6ysCH5bA6bLa5Voiz7wKvkodjsT+A2g0U2
	F6OY7E+HXx83Rs0QFiZy7OG4B9tfV+7dh/Stl4OM9rzhd802eG0cGoTkPEp2Mxs7+bjv+vCvtti
	/kUVxYKk25JAdGpvXzquMenMvQDIBRwthIg7d
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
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
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

