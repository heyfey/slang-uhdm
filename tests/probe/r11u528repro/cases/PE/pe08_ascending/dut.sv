package p;
  parameter logic [0:3][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module top(output logic [7:0] a);
  assign a = p::T[1];
endmodule
