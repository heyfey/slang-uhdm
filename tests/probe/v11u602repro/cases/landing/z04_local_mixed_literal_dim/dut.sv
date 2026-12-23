module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [3:0][N:1];
    m[0][1] = x;
    return m[0][1];
  endfunction
  assign y = f(a);
endmodule
