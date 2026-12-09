module top #(parameter int EN = 1)(input logic clk, input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    always_ff @(posedge clk) begin
      q <= 8'(sv);
    end
  end
endmodule
