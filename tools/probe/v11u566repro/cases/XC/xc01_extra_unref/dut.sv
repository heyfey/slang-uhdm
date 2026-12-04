module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module zeta(input logic i, output logic o); assign o = ~i; endmodule
module alpha(input logic i, output logic o); assign o = i; endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y);
  op_add u_op (.a(a), .b(b), .y(y));
endmodule
module mid_unused(input logic i, output logic o);
  alpha u_a (.i(i), .o(o));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.u_op use work.op_xor;
endconfig
