package p;
  const reg rx = 1'b1;
endpackage
module top(output reg z);
  assign z = p::rx;
endmodule
