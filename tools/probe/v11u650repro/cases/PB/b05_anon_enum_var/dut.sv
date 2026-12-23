module dut (output logic [7:0] w);
  enum logic [2:0] { NOP = 0, LD, ST, JMP } op;
  function automatic logic [7:0] f(input logic [7:0] a [ST]);
    return a[0];
  endfunction
  logic [7:0] x [ST];
  assign w = f(x);
endmodule
