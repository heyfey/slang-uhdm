package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 4'h3, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] x [LD];
  end
  assign w = g[0].x[0];
endmodule
