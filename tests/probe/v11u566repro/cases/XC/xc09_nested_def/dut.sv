module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y, z);
  module inner(input logic [7:0] i, output logic [7:0] o); assign o = ~i; endmodule
  inner u_in (.i(a), .o(z));
  op_add u_op (.a(a), .b(b), .y(y));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.u_op use work.op_xor;
endconfig
