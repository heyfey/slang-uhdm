module m #(parameter int W = 8) (input logic clk, input logic en, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] q, d;
    assign d = (en && (q == 8'h3)) ? '0 : en ? q + 1'b1 : q;
    always_ff @(posedge clk) q <= d;
    assign o = d;
  end
endmodule
module dut (input logic clk, input logic en, output logic [7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
