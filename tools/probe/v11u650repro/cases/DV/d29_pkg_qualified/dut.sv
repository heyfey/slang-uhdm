package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut (output logic [7:0] w);
  logic [7:0] x [opc::ST];
  assign w = x[0];
endmodule
