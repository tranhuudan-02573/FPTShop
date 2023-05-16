package vn.edu.hcmuaf.fit.controller.etc.impl;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.State;

public class StateDAO extends AbstractDAO<State> {
    public StateDAO() {
        super("states");
    }

}
