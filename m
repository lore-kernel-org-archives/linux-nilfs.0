Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548316;
	b=bB4jHx0YmY2sJlQaGulrXa2FzocAtCUTA3q2M8Y2v7JHBwVUgYD1LfhQx1UO1WgcP5CU
	 GF9fUtLFPVpzIbGlm4k989mOj4sJEOwn+Le/9fKfor76bFjfPwB8Uwh7y2DlCp89H1UQQ
	 G1Ym5+zD1p8i29VPoCzWlIVlbgqCLloytGzzQ8s1i0ZsWtGnJPzKnx+vclWc+6AHzUXvW
	 WYxNZF3/zgLM4CTGzezMEkmhC07bXsBlPqJ23Gu9ikMHMHLPdX6vk5WIU+BhNW5UkwV3k
	 lB+QK/+BXTGCOrVnzLCrgXTArEnCRjH+qVj+G8wk6yQmxgyYzivt6Q0zHZw8M/+tu1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548316;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=PXYly2R8OuQKoOKdCRH8tYexstVdXZjge7D80l/uOLo=;
	b=aZslAgpMVXsSCIicJHuTw7/9R/SE64xGs5JWv+x8y8GV3lxPi2we0uwkjXGzUkFoYAgq
	 /apOBKHZ55wbqi8sPyBXv8Kc4vjUW5358cMmBPhVTd+UL94oW72ZwUcvZTixoEzYRruj0
	 dM3Y8/LtYmh30SqU1TyLP3rOm2hG2udz3zTYIX4A8bt3jTBCJzczxzAXtHKFHtYS1L6Mq
	 GzRR2EBUNKomb8dJcSCDEq2feLPJdttqyzK8tYEIq5/YMeXKlqwAwGgA9UlVHGc30lrde
	 LCIiiDxSUSkCxNkw6DQYJhTp1BCbzAIdd81aC8ejTArW/X1kYhddITkt5msWQxgsIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IR3rXOXs;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C76606A683
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 12:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C76606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IR3rXOXs
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PXYly2R8OuQKoOKdCRH8tYexstVdXZjge7D80l/uOLo=;
	b=IR3rXOXsEKH7OdNma8coQ98uw4VIJ368LP2sTKu1LaZGVBDq0OPAPku+ZA2EmoHBmYSgz4cx4
	B5lXYCq8TFMNsa6TpQ/flEpj2dWebgF1O22s4f3Seafpcq4Elh7ciq+LcvClvCmZMWPpawWcxo4
	10OEd3i6LXOr1RHREJyI5AY=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jzCYL6X0gzRhQP;
	Tue, 29 Dec 2026 20:43:18 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id BFE814058C;
	Tue, 29 Dec 2026 20:44:59 +0800 (CST)
Received: from kwepemq500016.china.huawei.com (7.202.194.202) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 20:44:59 +0800
Received: from [10.108.234.194] (10.108.234.194) by
 kwepemq500016.china.huawei.com (7.202.194.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 20:44:58 +0800
Message-ID: <b5a7f0af-9e95-4330-a2be-153a43bd59db@huawei.com>
Date: Tue, 29 Dec 2026 20:44:58 +0800
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] nilfs2: MAP_SHARED stores lost after msync()/fsync(), still
 in v7.4 and mainline
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Pierre Gronau ndaal.eu
	<pierre.gronau@ndaal.eu>
CC: <slava@dubeyko.com>, <linux-nilfs@vger.kernel.org>
References: <8507802D-9D0E-478E-A925-7BE52BD75E5D@ndaal.eu>
 <CAKFNMo=iq4xtKO9CUwXPC0YWmnSJt7U+UF-NjiZFhB38cosyWQ@mail.gmail.com>
Content-Language: en-US
From: "wangjianjian (C)" <wangjianjian3@huawei.com>
In-Reply-To: <CAKFNMo=iq4xtKO9CUwXPC0YWmnSJt7U+UF-NjiZFhB38cosyWQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemq500016.china.huawei.com (7.202.194.202)

Hi Pierre,

As far as my understanding,  I think your analysis is right:

1.  mpage_read_folio() will try its best to use page read so that no 
buffer heads attached and

mark page as mappedtodisk.

2. For the lost particular page, the first page fault, 
nilfs_page_mkwrite() takes mappedtodisk

shortcut and set page to dirty. nilfs_dirty_folio() takes no buffer head 
path and set folio as dirty

and add file to nilfs dirty list.

3. msync() will wakeup log writer and nilfs_lookup_dirty_data_buffers() 
will create buffer heads for

folio if it doesn't have but don't set buffer head state correctly per 
folio's state.

4. If write the folio again, trigger the second page fault, 
nilfs_page_mkwrite() still takes mappedtodisk

path and set page to dirty. but at this time, nilfs_dirty_folio() takes 
the buffer head path and since buffer head's

state is not right(!dirty and !mapped), then nr_dirty == 0, so this file 
won't add to dirty list, then the second mmap

write lost.

Since mpage_read_folio() will always set folio as mappedtodisk(if all 
blocks are contiguous) and log writer always try

to create buffer heads for folio, and consider the iomap conversion, 
nilfs will finally convert to use it, I think we can just

delete the mappedtodisk shortcut in nilfs_page_mkwrite():

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index cce9bd98cc84..cffa7c8453a8 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -80,9 +80,6 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault *vmf)
         /*
          * check to see if the folio is mapped already (no holes)
          */
-       if (folio_test_mappedtodisk(folio))
-               goto mapped;
-
         head = folio_buffers(folio);
         if (head) {
                 int fully_mapped = 1;

By this way, nilfs_page_mkwrite() can ensure folio has buffer heads 
attached, although this may have some performance penalty.

Thanks.

On 12/24/2026 7:23 PM, Ryusuke Konishi wrote:
> On Thu, Dec 24, 2026 at 7:54 PM Pierre Gronau ndaal.eu wrote:
>>
>> Hello Ryusuke, hello Viacheslav,
>>
>> I reported this on GitHub in October and am bringing it to the list in
>> case it was missed there. NILFS2 silently loses data written through a
>> MAP_SHARED mapping, although the program calls msync(MS_SYNC) and
>> fsync() without an error and the file system is unmounted cleanly. The
>> problem is still present in v7.4 and in current mainline.
>>
>> We found it with /var/log on NILFS2: after a reboot, journalctl --verify
>> reported corrupt journal files, and the entries of that boot were gone.
>>
>> Shortest case, one process and no concurrent load:
>>
>> Write an 8 MiB file with pwrite() and fsync(), then unmount and
>> mount again, so that its pages are read from disk.
>> Map it MAP_SHARED and append 64-byte records, updating a record
>> count at offset 0 after each one.
>> Call msync(MS_SYNC) once after record 50000 and go on to 100000.
>> Call msync(MS_SYNC), munmap(), fsync() and close().
>> Unmount, mount and compare.
>>
>> The page cache is correct before the unmount. On disk, the count is
>> 50000 and records 50000-50047 are missing, which is the rest of the page
>> being filled at the first msync().
>>
>> Results of 2026-12-24, runs with lost data:
>>
>>                                  v7.4      mainline
>>
>>                                            19ccdec18fd3
>>
>> one msync() in the middle 3 of 3 3 of 3
>> concurrent fsync() on other file 3 of 3 3 of 3
>> no msync() in the middle 0 of 3 0 of 3
>> ext4, one msync() in the middle 0 of 3 0 of 3
>>
>> These runs used User Mode Linux (x86_64) and nilfs-utils 2.2.9. The
>> October runs on 6.12.113, 7.2.9 and v7.3 code, in a VirtualBox VM,
>> showed the same loss.
>>
>>  From reading the code, not from tracing, I think this happens:
>>
>> mpage_read_folio() sets mappedtodisk and attaches no buffers. The
>> first store is handled correctly by nilfs_dirty_folio().
>> The log write then attaches buffers in
>> nilfs_lookup_dirty_data_buffers() with create_empty_buffers(). They
>> are never marked BH_Mapped.
>> On the next store, nilfs_page_mkwrite() takes the mappedtodisk
>> shortcut. nilfs_dirty_folio() now finds buffers, skips them because
>> of !buffer_mapped(bh), and does not call nilfs_set_file_dirty().
>> The folio is dirty, but its buffers are clean and the inode is not
>> queued, so msync() and fsync() return 0 without writing the page.
>>
>> nilfs_dirty_folio(), nilfs_page_mkwrite() and
>> nilfs_lookup_dirty_data_buffers() are identical in v7.3, v7.4, mainline
>> 19ccdec18fd3 and for-next 124a4904ee3a. I have not run that for-next
>> commit.
>>
>> The reproducer source, all measurements and the full analysis are here:
>> https://github.com/nilfs-dev/nilfs2/issues/180
>>
>> Could you tell me whether you agree with the analysis, and where you
>> would prefer to fix it? I am glad to test patches.
>>
>> Thank you for maintaining NILFS2.
>>
>> Best regards,
>>
>>
>> Pierre Gronau
> 
> Hi Pierre,
> 
> Thank you for bringing this to the mailing list and for the
> detailed report, including reproduction steps and code analysis.
> 
> Sorry for the late reply, and please rest assured that this report
> has not been ignored or forgotten. I am aware of the issue, and it
> is currently at the top of my TODO list, though a heavy backlog of
> pending reports, reviews, and fixes has kept me from getting to it
> so far.
> 
> I am prioritizing rest during the year-end merge window (echoing
> Linus's call in his 7.4-rc7 mail as well), so I do not have a
> patch yet and plan to pick this up once the merge window closes
> around 7.5-rc1. When I get to it, I will go through your analysis
> carefully.  Since you already
> seem further along with the investigation than I am, would you be
> open to proposing a patch (whenever you have time)?
> 
> Best regards,
> Ryusuke Konishi
> 
>>
>>
>>
>> ndaal Gesellschaft für Sicherheit in der Informationstechnik mbH & Co KG
>> Geschäftsführer Carsten Dingendahl
>> Christophstraße 15-17
>>
>>
>> D 50670 Köln
>>
>> Telefon: +49 151 419 867 35
>>
>> Büro: +49 221 650 86 200
>>
>> Fax: +49 221 96986811
>> E-Mail: Pierre.Gronau@ndaal.eu
>>
>>
>> VAT ID DE329537036
>>
>> Amtsgericht K       HRA 35474
>>
>> Komplementärin   XSTeam Beteiligungs GmbH
>>
>> Geschäftsführer   Carsten Dingendahl
>>
>> Amtsgericht K       HRB 105499
>>
>>
> 

