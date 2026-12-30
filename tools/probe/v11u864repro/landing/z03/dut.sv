module a #(parameter W = 2) (input logic [W-1:0] x, output logic [W-1:0] y);
  assign y = ~x;
endmodule
module b(input logic [3:0] x, output logic [3:0] y);
  a #4 u(x, y);
endmodule
module c(input logic p, output logic q);
  assign q = p;
endmodule
