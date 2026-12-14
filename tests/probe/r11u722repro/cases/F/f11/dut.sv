module m #(parameter int W = 8) (input logic clk, input logic en, output logic [7:0] o);
  logic [7:0] d;
  if (1) begin : g
    logic [7:0] q;
    assign d = (q == 8'h3) ? '0 : q;
    always_ff @(posedge clk) q <= d;
  end
  assign o = d;
endmodule
module dut (input logic clk, input logic en, output logic [7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
