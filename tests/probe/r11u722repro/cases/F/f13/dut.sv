module m #(parameter int W = 8) (input logic clk, input logic en, output logic [7:0] o);
  logic [7:0] q;
  if (1) begin : g
    logic [7:0] d;
    assign d = (q == 8'h3) ? '0 : q;
    assign o = d;
  end
  always_ff @(posedge clk) q <= o;
endmodule
module dut (input logic clk, input logic en, output logic [7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
