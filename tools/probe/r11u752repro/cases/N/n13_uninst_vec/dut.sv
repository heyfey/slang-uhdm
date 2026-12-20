package pk;
  parameter int W = 4;
  typedef logic [W-1:0] mubi_t;
endpackage
module sub import pk::*; (input logic clk, input logic [W-1:0] a, output logic [3:0] o);
  mubi_t q;
  always_ff @(posedge clk) q <= a;
  assign o = q;
endmodule
module top (input logic clk, input logic [3:0] a, output logic [3:0] o);
  if (0) begin : g
    sub u(.clk(clk), .a(a), .o(o));
  end
  else begin : h
    assign o = a;
  end
endmodule
