module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module mid(input logic [7:0] a, b, output logic [7:0] y);
  op_add u_op (.a(a), .b(b), .y(y));
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y, r);
  mid m1 (.a(a), .b(b), .y(y));
  mid m2 (.a(a), .b(b), .y(r));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.m1.u_op use work.op_xor;
endconfig
