module m #(parameter int W = 8) (input logic clk, input logic en, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] q;
    logic [7:0] d;
    assign q = {en, 7'h1};
    assign d = (q == 8'h3) ? '0 : q;
    assign o = d;
  end
endmodule
module dut (input logic clk, input logic en, output logic [7:0] o);
  m u (.clk(clk), .en(en), .o(o));
endmodule
