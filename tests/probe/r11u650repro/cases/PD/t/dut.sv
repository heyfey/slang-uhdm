package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut import pk::*; (output logic [7:0] w);
  function automatic logic [7:0] f(input logic [7:0] a [C]);
    return a[0];
  endfunction
  logic [7:0] x [C];
  assign w = f(x);
endmodule
