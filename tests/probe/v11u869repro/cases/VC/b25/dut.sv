package p;
  var reg rx;
endpackage
module top(output reg z);
  assign z = p::rx;
endmodule
