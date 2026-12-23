module top #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] g(logic [7:0] x, logic [4:0] r);
    logic [7:0] o;
    o = x;
    o[4:0] ^= r;
    return o;
  endfunction
  localparam int L = 2;
  assign y = g(a, L + 1);
endmodule
