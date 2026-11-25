package p;
  parameter logic [63:0] D = 64'hf79780bc735f3843;
endpackage
module top import p::*; #(parameter logic [63:0] P = D) (output logic o);
  assign o = 1'b0;
endmodule
