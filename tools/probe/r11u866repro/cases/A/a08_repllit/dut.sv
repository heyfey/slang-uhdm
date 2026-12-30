// abstains: a replication of literals (golden folds the whole with a
// typespec; UtdSV sparc_exu_shft `{48{1'b0}}`)
module top(input logic a);
  foo u1(.x({4{1'b0}}));
endmodule
