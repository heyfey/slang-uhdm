package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST } op_t;
endpackage
module sub import opc::*; (output logic [7:0] o);
  logic [7:0] x [LD][LD];
  assign o = 8'h0;
endmodule
module dut import opc::*; (output logic [7:0] w);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.o());
  end
  assign w = 8'h0;
endmodule
