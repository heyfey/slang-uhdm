module m (input logic clk, input logic en, output logic [2:0][7:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] q, d;
    assign d = (q == i) ? '0 : q + 1'b1;
    always_ff @(posedge clk) q <= d;
    assign o[i] = d;
  end
endmodule
module dut (input logic clk, input logic en, output logic [2:0][7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
