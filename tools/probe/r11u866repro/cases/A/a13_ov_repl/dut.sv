// abstains (override): a replication (golden BIN of the bits)
module top(input logic a);
  foo #(.W({2{2'b01}})) u1(.x(a));
endmodule
