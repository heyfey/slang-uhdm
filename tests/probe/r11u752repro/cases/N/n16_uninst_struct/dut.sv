package pk;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
endpackage
module sub import pk::*; (input logic clk, input s_t a, output s_t o);
  s_t q;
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
