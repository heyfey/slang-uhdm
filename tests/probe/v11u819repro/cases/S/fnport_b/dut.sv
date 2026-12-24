module top #(parameter int PN = 2) (input logic [15:0] a, output logic o);
  function automatic logic [(PN << 1):0] f(input logic [(PN << 1):0] x);
    return x;
  endfunction
  logic [(PN << 1):0] t;
  assign t = f(a);
  assign o = t[0];
endmodule
