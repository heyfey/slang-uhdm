module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  integer a = 3;
  function automatic void fo(output int r); r = 9; endfunction
  initial fo(a);
  assign o = a;
endmodule
