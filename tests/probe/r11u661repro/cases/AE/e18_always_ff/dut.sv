module top(input logic clk, input logic c, output logic o);
  if (1) begin : g
    enum logic {A, B} s;
    always_ff @(posedge clk) s <= c ? A : B;
    assign o = s;
  end
endmodule
