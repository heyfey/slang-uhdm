parameter int N = 2;
module top(input logic x, output logic y);
  function int f(input int v [N]);
    return v[0];
  endfunction
  assign y = x;
endmodule
