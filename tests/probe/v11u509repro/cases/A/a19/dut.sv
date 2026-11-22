module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
  function automatic integer g(input integer x); return x * 2; endfunction
generate
  case (f(g(n_p)))
    f(1): begin : c1 assign o = a; end
    g(n_p), f(n_p): begin : c2 assign o = ~a; end
    default: begin : cd assign o = '0; end
  endcase
  assign p = a;
endgenerate
endmodule
module top; endmodule
