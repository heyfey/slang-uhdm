package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  class k;
    task automatic t(input logic [7:0] a [ST]);
    endtask
  endclass
  assign w = 0;
endmodule
