module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] a);
    return a + $bits(8'h2);
  endfunction
  assign o = f(i);
endmodule
