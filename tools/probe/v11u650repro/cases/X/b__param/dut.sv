package opc;
  typedef enum logic [7:0] { NOP = 1, LD = 'b110, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  localparam logic [7:0] PA [LD] = '{default: 8'h3};
  assign w = PA[0];
endmodule
