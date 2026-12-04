module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y);
  op_add u_op (.a(a), .b(b), .y(y));
endmodule
module dut2(input logic [7:0] a, b, output logic [7:0] y);
  op_xor u_op (.a(a), .b(b), .y(y));
endmodule
config cfg2;
  design work.dut2;
  default liblist work;
  instance dut2.u_op use work.op_add;
endconfig
config cfg;
  design work.dut;
  default liblist work;
  instance dut.u_op use work.op_xor;
endconfig
