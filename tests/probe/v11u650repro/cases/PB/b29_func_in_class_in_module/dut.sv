package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  class k;
  function automatic logic [7:0] f(input logic [7:0] a [ST]);
    return a[0];
  endfunction
  endclass
  assign w = 0;
endmodule
