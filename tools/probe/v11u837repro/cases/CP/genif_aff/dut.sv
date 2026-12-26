module top #(parameter E = 1) (input logic clk, input logic [31:0] t, output logic [31:0] o);
  if (E) begin : g
    int a = 3;
    always_ff @(posedge clk) a <= t;
    assign o = a;
  end
endmodule
