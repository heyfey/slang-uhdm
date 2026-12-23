parameter int N = 2;
class C;
  function int f(input int v [N]);
    return v[0];
  endfunction
endclass
module top(input logic x, output logic y);
  assign y = x;
endmodule
