class Message < ApplicationRecord
  acts_as_votable

  def bookmark(user)
    if user.voted_up_on? self, vote_scope: "bookmark"
      unvote_by user, vote_scope: "bookmark"
    else
      upvote_by user, vote_scope: "bookmark"
    end
  end

  def vote_message(type, user)
    if type.to_sym == :up
      user.liked?(self, vote_scope: "like") ? user.unvote_for(self, vote_scope: "like") : liked_by(user, vote_scope: "like")
    else
      user.disliked?(self, vote_scope: "like") ? user.unvote_for(self, vote_scope: "like") : disliked_by(user, vote_scope: "like")
    end
  end
end
