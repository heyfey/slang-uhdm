package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  function automatic logic [7:0] f();
    logic [7:0] loc [ST];
    loc[0] = 1;
    return loc[0];
  endfunction
  assign w = f();
endmodule
