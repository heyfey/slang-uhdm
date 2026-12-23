package p;
  enum logic [7:0] { A = 8'h3c, B = 8'h01 } e;
endpackage
module top(output logic [7:0] w);
  assign w = p::e;
endmodule
