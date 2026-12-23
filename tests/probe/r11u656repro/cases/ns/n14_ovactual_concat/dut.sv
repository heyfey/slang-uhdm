package p;
  parameter logic [31:0] P = {16'd1, 16'd2};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
