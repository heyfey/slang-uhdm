module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  logic [31:0] a = 3;
  function automatic void fo(output int r); r = 9; endfunction
  initial fo(a);
  assign o = a;
endmodule
