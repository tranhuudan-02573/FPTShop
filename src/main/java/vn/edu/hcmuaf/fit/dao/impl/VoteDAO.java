package vn.edu.hcmuaf.fit.dao.impl;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.review.Vote;

import java.sql.Timestamp;

public class VoteDAO extends AbstractDAO<Vote> {
    public VoteDAO() {
        super("votes");
    }

    public void save(Vote v) {
        v.setCreated_at(new Timestamp(System.currentTimeMillis()));
        v.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert(" insert into votes(userId,commentId,`like`,created_at,updated_at) values(:t.userId,:t.commentId,:t.like,:t.created_at,:t.updated_at)", v);
    }

    public void delete(Vote v) {
        delete(" delete from votes where userId=:t.userId and commentId=:t.commentId and `like`=:t.like", v);
    }

    public void toggle(Vote v) {
        v.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        if (v.getLike() == 1) {
            update(" update votes set `like` =-1 where userId=:t.userId and commentId=:t.commentId and `like`=:t.like", v);
        }
        if (v.getLike() == -1) {
            update(" update votes set `like` =1 where userId=:t.userId and commentId=:t.commentId and `like`=:t.like", v);
        }


    }
}
