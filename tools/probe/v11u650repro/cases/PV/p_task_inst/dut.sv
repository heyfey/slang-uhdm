package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
program prg import opc::*; (output logic [7:0] w);
  task automatic t(input logic [7:0] a [ST]);
  endtask
  assign w = 0;
endprogram
module dut (output logic [7:0] w);
  prg u (.w(w));
endmodule
