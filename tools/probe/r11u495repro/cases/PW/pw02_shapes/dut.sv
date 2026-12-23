// r11u495 grid PW, cell pw02: the operand-count axis — one row
// (`[0:0][3:0]`, 4 / 1 = 4, v1.87 read 1), a square (`[1:0][1:0][1:0]`,
// 8 / 2 = 4 both ways), three rows of a non-square (`[2:0][1:0][3:0]`,
// 24 / 3 = 8, v1.87 read 6).
module pw02_shapes (output logic [3:0] a, output logic [1:0] b, output logic [3:0] c);
  parameter logic [0:0][3:0] Q = '{'{1'b1, 1'b0, 1'b0, 1'b0}};
  parameter logic [1:0][1:0][1:0] S = '{'{2'd1, 2'd2}, '{2'd3, 2'd0}};
  parameter logic [2:0][1:0][3:0] T = '{'{4'd1, 4'd2}, '{4'd3, 4'd4}, '{4'd5, 4'd6}};
  assign a = Q[0];
  assign b = S[1][0];
  assign c = T[2][1];
endmodule
