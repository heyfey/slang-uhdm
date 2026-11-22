module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
generate
  case (n_p)
    1: assign o = a;
    default: begin : cd assign o = ~a; end
  endcase
  if (f(n_p) == 3) begin : g assign p = a; end
endgenerate
endmodule
module top; endmodule
