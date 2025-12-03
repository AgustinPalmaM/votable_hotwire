module MessagesHelper
  def vote_button(message, type_vote)
    liked = current_user&.liked?(message, vote_scope: "like")
    disliked = current_user&.disliked?(message, vote_scope: "like")

    if type_vote == :up
      icon = liked ? "liked.svg" : "liked_image.svg"
      path = vote_message_path(message, type: "up")
    else
      icon = disliked ? "disliked.svg" : "dislike_image.svg"
      path = vote_message_path(message, type: "down")
    end

    if current_user
      link_to path, data: { turbo_method: :patch } do
        image_tag icon, class: "cursor-pointer"
      end
    else
      image_tag icon
    end
  end
end
