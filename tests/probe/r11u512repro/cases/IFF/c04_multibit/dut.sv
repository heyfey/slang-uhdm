module top(input logic [3:0] a, input logic [3:0] b, output logic o, output logic p);
  assign o = !(a <-> b);
  assign p = (a <-> b) && (b <-> a);
endmodule
