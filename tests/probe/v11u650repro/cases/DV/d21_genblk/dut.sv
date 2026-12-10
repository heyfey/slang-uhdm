package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  if (1) begin : g
    logic [7:0] x [ST];
    assign x[0] = 1;
    assign w = x[0];
  end
endmodule
