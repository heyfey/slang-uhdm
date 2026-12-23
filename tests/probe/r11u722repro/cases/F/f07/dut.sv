module m (input logic clk, input logic en, output logic [7:0] o);
  logic [7:0] q, d;
  if (1) begin : g
    assign d = en ? q + 1'b1 : q;
  end
  always_ff @(posedge clk) q <= d;
  assign o = d;
endmodule
module dut (input logic clk, input logic en, output logic [7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
