package p;
  parameter logic [63:0] D = 64'hf79780bc735f3843;
endpackage
module top import p::*; #(parameter logic [63:0] P = D) (output logic [63:0] o);
  assign o = P;
endmodule
