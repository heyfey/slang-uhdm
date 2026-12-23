module sub #(parameter int W = 4, parameter int P = 12)
            (input logic [7:0] i, output logic [7:0] a, b, c, d, e);
  assign a = W'(5) + W'(P);
  assign b = 8'(3) - W'(5);
  assign c = {4'b1111 + 4'b0001, 4'b0001 + 4'b0001};
  assign d = (8'b11110000 + 8'b00010000) * 8'b00000010;
  assign e = i + (4'b1000 + 4'b0111);
endmodule
module y01(input logic [7:0] i, output logic [7:0] a0, b0, c0, d0, e0, a1, b1, c1, d1, e1);
  sub u0(i, a0, b0, c0, d0, e0);
  sub #(.W(8), .P(3)) u1(i, a1, b1, c1, d1, e1);
endmodule
