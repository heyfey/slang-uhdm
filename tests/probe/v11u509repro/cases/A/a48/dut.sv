module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
  function automatic integer g(input integer x); return x * 2; endfunction
generate
  case (f(g(n_p)))
    5: begin : c1 assign o = a; end
    default: begin : cd assign o = ~a; end
  endcase
endgenerate
  assign p = a;
endmodule
module top; endmodule
