module top #(parameter E = 1) (input logic clk, input logic [31:0] t, output logic [31:0] o);
  if (E) begin : g
    int a = 3;
    assign o = a;
  end
endmodule
