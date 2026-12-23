module op_add #(parameter int W = 8) (input logic [W-1:0] a, b, output logic [W-1:0] y);
  assign y = a + b;
endmodule
module op_xor #(parameter int W = 8) (input logic [W-1:0] a, b, output logic [W-1:0] y);
  assign y = a ^ b;
endmodule
module dut(input logic [3:0] a, b, output logic [3:0] y, r);
  op_add #(.W(4)) u_op (.a(a), .b(b), .y(y));
  op_add #(4) u_ref (.a(a), .b(b), .y(r));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.u_op use work.op_xor;
endconfig
