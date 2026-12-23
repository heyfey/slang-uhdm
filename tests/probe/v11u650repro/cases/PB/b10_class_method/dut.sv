package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
  class k;
    function logic [7:0] f(input logic [7:0] a [ST]);
      return a[0];
    endfunction
  endclass
endpackage
module dut (output logic [7:0] w);
  assign w = 0;
endmodule
