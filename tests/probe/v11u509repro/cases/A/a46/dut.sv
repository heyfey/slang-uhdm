module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
  function automatic integer f(input integer x); return x + 1; endfunction
  function automatic integer g(input integer x); return x * 2; endfunction
generate
  case (f(n_p))
    f(2): begin : c1
      case (g(n_p))
        g(2): begin : c11 assign o = a; end
        default: begin : c1d assign o = ~a; end
      endcase
    end
    default: begin : cd assign o = ~a; end
  endcase
  assign p = a;
endgenerate
endmodule
module top; endmodule
