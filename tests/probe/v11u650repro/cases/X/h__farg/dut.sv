package opc;
  typedef enum logic [7:0] { NOP = 1, LD = 'h6, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  function automatic logic [7:0] f(input logic [7:0] a [LD]);
    return a[0];
  endfunction
  logic [7:0] q [LD];
  assign w = f(q);
endmodule
