module top #(parameter int N = 1)(input logic clk, input logic [3:0] a, output logic [3:0] o);
  if (N == 1) begin : g
    always_ff @(posedge clk) begin
      l1: if (a[0]) o <= a; else o <= 4'h3;
    end
  end else begin : h
    assign o = 4'h0;
  end
endmodule
