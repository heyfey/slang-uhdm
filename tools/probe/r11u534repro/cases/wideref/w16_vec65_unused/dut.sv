package p;
  parameter logic [64:0] D = 65'h1f79780bc735f3843;
endpackage
module top import p::*; #(parameter logic [64:0] P = D) (output logic o);
  assign o = 1'b0;
endmodule
