package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module sub import pk::*; (input logic clk, input e_t a, output e_t o);
  e_t q;
  always_ff @(posedge clk) q <= a;
  assign o = q;
endmodule
module top (input logic clk, input logic [1:0] a, output logic [1:0] o);
  if (0) begin : g
    sub u(.clk(clk), .a(pk::e_t'(a)), .o(o));
  end
  else begin : h
    assign o = a;
  end
endmodule
