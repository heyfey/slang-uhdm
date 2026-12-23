module dut (input logic [7:0] a, output logic [7:0] o);
  logic [7:0] mv;
  assign mv = a;
  if (1) begin : g
    wire [7:0] w = mv ^ 8'h1;
    assign o = w;
  end
endmodule
