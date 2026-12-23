module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  localparam L = N * 2;
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [L-1:0];
    logic [7:0] k [0:L];
    m[0] = x; k[0] = m[0];
    return k[0];
  endfunction
  assign y = f(a);
endmodule
