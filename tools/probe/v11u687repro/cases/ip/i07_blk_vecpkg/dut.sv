package p;
  parameter int N = 2;
endpackage
module top import p::*; (input logic [1:0] i, output logic [1:0] o);
  always_comb begin
    logic [N-1:0] w;
    w = i;
    o = w;
  end
endmodule
