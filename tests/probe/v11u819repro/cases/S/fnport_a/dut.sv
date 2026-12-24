module top #(parameter int PN = 2) (input logic [15:0] a, output logic o);
  function automatic logic [(4'd1 << 3):0] f(input logic [(4'd1 << 3):0] x);
    return x;
  endfunction
  logic [(4'd1 << 3):0] t;
  assign t = f(a);
  assign o = t[0];
endmodule
