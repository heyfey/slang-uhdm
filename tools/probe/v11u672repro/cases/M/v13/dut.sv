package p;
  typedef logic [1:0] t;
endpackage
module top(output logic o);
  localparam p::t [1:0][3:0] P = '1;
  assign o = ^P;
endmodule
