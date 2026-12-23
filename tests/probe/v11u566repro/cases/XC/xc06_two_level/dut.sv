module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module mid(input logic [7:0] a, b, output logic [7:0] y);
  op_add u_op (.a(a), .b(b), .y(y));
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y);
  mid u_m (.a(a), .b(b), .y(y));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.u_m.u_op use work.op_xor;
endconfig
