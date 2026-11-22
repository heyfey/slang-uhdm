module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
  function automatic integer g(input integer x); return x * 2; endfunction
generate
  if (f(g(n_p)) > 2) begin : gi
    assign o = a;
  end
  assign p = a;
endgenerate
endmodule
module top; endmodule
