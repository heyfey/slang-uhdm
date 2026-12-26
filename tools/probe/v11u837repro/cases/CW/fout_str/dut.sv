module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  struct packed { logic [15:0] h; logic [15:0] l; } a = 32'h0001_0002;
  function automatic void fo(output int r); r = 9; endfunction
  initial fo(a.l);
  assign o = a;
endmodule
