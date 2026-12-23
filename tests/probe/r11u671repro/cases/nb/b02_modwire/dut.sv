module dut (input logic [7:0] a, output logic [7:0] o);
  wire [7:0] mw;
  assign mw = a;
  if (1) begin : g
    wire [7:0] w = mw ^ 8'h1;
    assign o = w;
  end
endmodule
