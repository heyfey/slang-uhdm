module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  begin : b1
    assign o = a;
  end
  begin : b2
    assign p = a;
  end
endgenerate
endmodule
module top; endmodule
