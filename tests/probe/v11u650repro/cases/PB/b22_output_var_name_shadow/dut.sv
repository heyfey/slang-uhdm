package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] ro [LD]);
  localparam int LD2 = 1;
  assign ro[0] = 8'd3;
endmodule
