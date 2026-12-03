class ArchiveController < ApplicationController

  def index
    @files = archive_files
  end

  def show
    @file = archive_files.find { |file| file[:id] == params[:id] }
  
    raise ActiveRecord::RecordNotFound unless @file
  
    # user_001の記録を読んだことを保存
    if @file[:id] == "user_001"
      session[:read_user_001] = true
    end
  end

  private

  def archive_files
    [
      {
        id: "readme",
        name: "readme.txt",
        description: "サイトの説明",
        date: "2026-11-20",
        content: "WELCOME TO 404.\n\nこのサイトは存在しません。\n\nそれでも、あなたはここにいます。"
      },
      {
        id: "log_001",
        name: "log_001.txt",
        description: "アクセス記録",
        date: "2026-11-25",
        content: "ACCESS LOG 001\n\nUNKNOWN USER CONNECTED.\n\n接続元：UNKNOWN\n状態：CONNECTED"
      },
      {
        id: "user_001",
        name: "user_001.dat",
        description: "ユーザー情報",
        date: "2026-11-29",
        content: "USER ID: user_001\n\nSTATUS: UNKNOWN\nLAST LOGIN: 03:33:33\n\nこのユーザーは存在しません。\n\n本当に？"
      },
      {
        id: "deleted_user",
        name: "deleted_user.txt",
        description: "削除されたユーザー",
        date: "2026-11-30",
        content: "DELETED USER RECORD\n\nUSER DATA NOT FOUND.\n\n削除処理に失敗しました。"
      },
      {
        id: "error_404",
        name: "error_404.log",
        description: "システムエラー",
        date: "2026-12-01",
        content: "ERROR CODE: 404\n\nUSER_001 HAS BEEN FOUND.\n\nSYSTEM STATUS: UNSTABLE"
      }
    ]
  end

end