module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [(N > 2 ? N : 2)-1:0];
    m[0] = x;
    return m[0];
  endfunction
  assign y = f(a);
endmodule
