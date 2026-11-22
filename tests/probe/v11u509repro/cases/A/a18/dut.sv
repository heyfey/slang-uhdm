module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  if (n_p > 3) begin : g
    assign o = a;
  end else begin : h
    assign o = ~a;
  end
  case (n_p)
    1: begin : c1 assign p = a; end
    default: begin : cd assign p = ~a; end
  endcase
endgenerate
endmodule
module top; endmodule
