package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  task automatic t(output logic [7:0] o);
    logic [7:0] x [LD];
    o = x[0];
  endtask
  initial t(w);
endmodule
