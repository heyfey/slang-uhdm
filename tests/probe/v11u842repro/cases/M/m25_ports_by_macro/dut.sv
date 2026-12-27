`define PO output logic x, output logic i,
module sub(input logic j0, `PO output logic j);
  assign x = j0; assign i = j0; assign j = j0;
endmodule
module top(input logic a, output logic [2:0] o);
  sub u(.j0(a), .x(o[0]), .i(o[1]), .j(o[2]));
endmodule
