package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  import "DPI-C" function void dpf(input bit [7:0] a [ST]);
  assign w = 0;
endmodule
