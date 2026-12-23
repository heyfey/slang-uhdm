module sub #(parameter type mubi_t = logic [3:0]) (input logic clk, input mubi_t a, output mubi_t o);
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
