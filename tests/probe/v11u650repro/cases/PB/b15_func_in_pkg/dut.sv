package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
  function automatic logic [7:0] f(input logic [7:0] a [ST]);
    return a[0];
  endfunction
endpackage
module dut (output logic [7:0] w);
  logic [7:0] x [2];
  assign w = opc::f(x);
endmodule
