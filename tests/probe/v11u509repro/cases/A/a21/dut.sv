module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
generate
  case (n_p)
    f(1): begin : c1
      if (f(n_p) > 2) begin : g assign o = a; end
    end
    default: begin : cd assign o = ~a; end
  endcase
endgenerate
  assign p = a;
endmodule
module top; endmodule
