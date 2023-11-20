package vn.edu.hcmuaf.fit.constant;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Getter
public enum Certificate {
    AVAILABLE("AVAILABLE"),
    EXPIRED("EXPIRED"),
    UNSAFE("UNSAFE"),
    DELETED("DELETED"),
    SELECTED("SELECTED");

    private final String query;

}
