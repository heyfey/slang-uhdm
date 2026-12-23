package p;
  parameter int P = $bits(4'h1);
endpackage
module top(output logic [7:0] wa);
  assign wa = p::P;
endmodule
