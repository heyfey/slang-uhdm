module op_add(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a + b;
endmodule
module op_xor(input logic [7:0] a, b, output logic [7:0] y);
  assign y = a ^ b;
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y, r);
  if (1) begin : g
    op_add u_op (.a(a), .b(b), .y(y));
  end
  op_add u_ref (.a(a), .b(b), .y(r));
endmodule
config cfg;
  design work.dut;
  default liblist work;
  instance dut.g.u_op use work.op_xor;
endconfig
