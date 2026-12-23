module top #(parameter int R = 2) (input logic [3:0] a, output logic [3:0] o);
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] m [R:0];
    m[0] = x;
    return m[0];
  endfunction
  assign o = f(a);
endmodule
