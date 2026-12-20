module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  function automatic logic [3:0] f(input logic [3:0] x); return ~x; endfunction
  assign o = f(u.arr[1][3:0]);
endmodule
