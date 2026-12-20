オンラインくじ 公開用ファイル

内容
- index.html : くじ画面
- setup.sql : Supabaseの抽選在庫と安全な同時抽選処理を作るSQL

公開手順（無料枠の範囲内）
1. Supabaseで新規プロジェクトを作成。
2. SQL Editorでsetup.sqlの内容を貼り付けてRun。
3. Project Settings > API からProject URLとanon/publishable keyを取得。
4. index.htmlを開き、画面下部の初回設定欄にURLとキーを入力して接続確認。
5. GitHubにindex.htmlをアップロードし、VercelでそのリポジトリをImportしてDeploy。
6. 発行された vercel.app のURLを共有。

注意
- Vercel Hobbyは個人・非商用向け。用途が商用ならプラン規約を確認してください。
- Supabase無料枠には容量・利用上限があり、超過時は停止や制限の可能性があります。
- anon/publishable keyはブラウザ公開用キーです。service_role keyやDBパスワードは絶対に入力・公開しないでください。
- このサンプルは1,100本/39本で初期化します。SQLは同じプロジェクトで再実行しても既存の残数を上書きしません。
- 当たりの表示と残数はDBのトランザクションで一括更新します。抽選結果は参加者共通です。
- 端末やブラウザを変えて何度でも引けます。くじが残っている限り毎回1本消費します。
- 本番利用前に必ずテストし、抽選企画・景品表示・利用規約等に関する法令や各サービス規約を確認してください。
