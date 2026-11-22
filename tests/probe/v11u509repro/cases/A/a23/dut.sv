module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  if (n_p > 1) begin : outer
    case (n_p)
      2: begin : c2 assign o = a; end
      default: begin : cd assign o = ~a; end
    endcase
  end
  assign p = a;
endgenerate
endmodule
module top; endmodule
