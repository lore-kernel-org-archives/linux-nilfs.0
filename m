Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066291;
	b=sugSyuB2taXbwnuE8CeQtoOwKj0OAkA1SUDZ97w6ih7k4cG0fIj2NVpHBPpoxPq6TZnA
	 aQOfpS+zXN+mHQ6tfL3xr9dQDbGMb2CVMZdYiuhNqRrdLZJmGKIhV9Ct/9Awa1n0NUUNV
	 WTzNA3Zh7vPYJ52/Dd4Wuo6pabyvnfCpw76mDDafn8B4lsz+ytguggUJqe8TT0/PipWWm
	 huo1T97F4qcCX5uqaQBsXwFyqXVdghTRx1lmdKvuTnwoUxpHI8Q2GAOuLwaswXLMjCeDS
	 wyd4lFIdttaMD5yq35q9Bcsao+dDpc0p9HDLKc7b0+xYkZ/e+1QhDWqv/soo2Pkwlmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
	b=nPAWujZFrbJ9UD9AU/wDomBc4v3KZLqEdnFZLGjtPgmtm/KxOPItHWXjuw6/eynEZUAT
	 fJ8qASRessO+MoPZcYN/NQWclvr0pNsPjJrbHfBGqy44ednoEslaqsxPlo82FHPU8PbRt
	 JSkzqNsq5iZpH+2Eil1b27RvgGGroDu+3DXTiM5Wh6f8WJb4MJxW0g4DfxqVtMGIj3fUb
	 4kCJpMJzLTVBTe4S8n0OFe/p5N9l9FpoOl15Yv3cjwniTB8GNAuTtyMxkPokPtKylBx/K
	 DBJXpLmyCMTJMe7u2k8t9r/rv6qlsdeVmD3a4WLWAcRTYCEmrS8HjZ69wqhReoPxYqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E6A606A68E
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E6A606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c9138f7edso263319385a.1
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066289; x=1798671089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=GASEm0YtYgADdy+GKiGOg3kJ4EW2LWxZQS8WU9ed4VotQaHsJj6Fq9g7LKhLLq+f19
         1eyPYiCC6G9Pr7E96OwTiPhJw0AYJGjzVQsvSwGpVZLYnIQflfOVzlrYMRvzWktNQU4/
         WFM+krkTmBd2FxF1gL4Ukb2iAcgjUgD36qy/Fpt2L6hgLZlN5+yr2+bHaD2VD7z7n7dH
         EiRAaon75HYbOELUorE8q/14Fpu7qrP5/coSNDgclzm3ugABzWQhjSU4bwxknsDzZ7qr
         tgCsvccbsy6/CtQJkNLHiH0Vv1L/k+a1E0K9Rryxk1WYgXd72yqgUdzv8wPbqHxFXjCB
         OvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066289; x=1798671089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=WiSzVFI4KFWSe47athPbLADNXss7nI+Jg4iiD9POGCLQt1vfnEnYJdVbDQVYTcmtlK
         oOQBN7R4+6W1ZBZWSYEfolJS+9JiRC6vZlwc94Z30wxf4V12ufosPcxmF5QpT3T4t4e0
         zeRiTKcvrI67Lw54lFpTW0yP6IsGyglNK+pJ9N6i6nA9TPY4zAK2QXQvVBUBlh+QhCOP
         7NoQoJMNxUaX5zqduQ0azfZX4tnOqtATUD3xqzhoACdXUSQY4EoGEhQ9Xd8yU7teqyG5
         6Fdreoto7q1L41XdsvzqxWOY57zUP6/DVRaYACD4x/f/FkdcE6i2KEKgKguAv46Ig2RA
         6fxw==
X-Gm-Message-State: AB4q+uGW3O9PpbRrocfZqNfy8T3BwPonf9PD2tPijZnvt8VHIezq6b/F
	MxujvfIN4Iba/DTy7nEul2eLvxWX6g044y03erSgYP8S/GiTwVXXn0W6
X-Gm-Gg: AZFdTZcL5fc1wL2Dmx6g5Xipo6Us91uCfIaEX63Jr0DXiEBk9RJNgKv1jcPnG1anFhM
	CSvbur4Nspc0KWUdIUJG4uYFHYziXmVWYN0Pojm+15+vlU9k9LQ+7yU//0sDkYQ54PYUTdKFqTU
	/ivyB+UgUHzUHivQNHGp6dsJa0ax9yb7V1b2mKbPuLJqQsvI2oJUn7FFwM/hnxxKzhP0lUVc9yZ
	YqgniF9VLW7jXHFA67Iov20ldlGEtdGztcPmGGFRzg28GxqG9Yk3/smsPl/C7hj3cNywU0BaL56
	L6FPwDdg0pwKlQqYA2rbS+NjT+uvVHzSNMNbxDMqU4W3c7dcLxMvxCzkJjqqRT2FqbOQy88N+Sh
	i5UW83Oszq3Gpa/gIU5As8fZ5cglawj6b8PTT5nGV2HbxT14DzZRrjepYd+UrvfmOoaL1vbqHrR
	x2xndLEDAaWSR86OyQxqpT11nz5bD+KtLgQRF0B8JNoG0NtJrSxa6xUmATwQcKXOjFZ8dO5rsZL
	HhaG5J6DhPwGEtsGa3ZlOQD1hVIskMMndAkEBwLbIuHF8s3L7uS6CApmzmrd0uF9ufu20RIv2xR
	AXGaB0c0u0fVO7DhpJnHnWTf6q+h501jKDpsQyCgTl3TAHCk0lTmtry1pq2bLh6u8NfxPZv0QFD
	lGZGJ4A/Gf9J+CjP4aK88IWtADA==
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id af79cd13be357-95627842368mr1263202285a.6.1798066289586;
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1132335185a.12.2026.12.23.14.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 02/10] ufs: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:13 +0300
Message-ID: <20261223225121.304-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ufs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index f23e607a3b2c..0d73fa9d3415 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

