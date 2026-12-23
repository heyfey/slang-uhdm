package p;
  parameter logic [64:0] D = 65'h1f79780bc735f3843;
endpackage
module top import p::*; #(parameter logic [64:0] P = D) (output logic [64:0] o);
  assign o = P;
endmodule
