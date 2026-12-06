class LostController < ApplicationController
  def index
    @areas = area_list
  end

  def show
    @area = find_area
  end

  def explore
    @area = find_area

    choices = {
      "look" => {
        title: "LOOK AROUND",
        message: "誰もいない。\n\n店のシャッターはすべて閉まっている。\n\nしかし、奥の通路に人影が見えた気がした。"
      },
      "board" => {
        title: "INFORMATION BOARD",
        message: "館内案内図を見つけた。\n\n現在地：1F\n営業時間：UNKNOWN\n\n案内図の隅に、手書きの文字が残されている。\n\n「出口はありません」"
      },
      "listen" => {
        title: "LISTEN CAREFULLY",
        message: "静まり返ったモール。\n\n遠くから、かすかな足音が聞こえる。\n\n……こちらに近づいている。"
      }
    }

    @result = choices[params[:choice]]

    unless @result
      redirect_to lost_area_path(@area[:id]), alert: "INVALID ACTION"
      return
    end

    render :show
  end

  private

  def find_area
    area_list.find { |area| area[:id] == params[:id] } ||
      raise(ActiveRecord::RecordNotFound)
  end

  def area_list
    [
      {
        id: "mall",
        name: "EMPTY MALL",
        description: "A SHOPPING MALL WITH NO VISITORS.",
        status: "ACCESSIBLE",
        message: "営業時間は終了しました。\n\n館内にお客様はいません。\n\nそれでも、どこかから音が聞こえる。"
      },
      {
        id: "office",
        name: "OFFICE 404",
        description: "AN ABANDONED OFFICE BUILDING.",
        status: "ACCESSIBLE",
        message: "THE OFFICE IS EMPTY.\n\nALL EMPLOYEES HAVE LEFT."
      },
      {
        id: "hotel",
        name: "HOTEL UNKNOWN",
        description: "A HOTEL WITH NO EXIT.",
        status: "ACCESSIBLE",
        message: "WELCOME TO YOUR ROOM.\n\nYOU NEVER CHECKED IN."
      },
      {
        id: "unknown",
        name: "???",
        description: "LOCATION DATA CORRUPTED.",
        status: "LOCKED",
        message: "LOCATION NOT FOUND."
      }
    ]
  end
end