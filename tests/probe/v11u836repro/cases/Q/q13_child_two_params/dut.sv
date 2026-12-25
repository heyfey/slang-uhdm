module sub(a, y);
  parameter W = 1;
  (* k = "v" *)
  input [W-1:0] a;
  wire [W-1:0] a;
  output [W-1:0] y;
  assign y = a;
endmodule
module top(input [3:0] i, output [3:0] o);
  sub #(.W(1)) u1(.a(i[0]), .y(o[0]));
  sub #(.W(3)) u2(.a(i[3:1]), .y(o[3:1]));
endmodule
