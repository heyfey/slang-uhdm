package p;
  parameter logic [3:0][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module top(output logic [7:0] a, b);
  assign a = p::T[2];
  assign b = p::T[0];
endmodule
