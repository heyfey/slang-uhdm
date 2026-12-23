package p;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
endpackage
module top(input logic clk, input logic [2:0] v, output logic [5:0] o);
  p::s_t [1:0] a [2];
  always_ff @(posedge clk) begin
    a[0][0] <= v; a[0][1] <= ~v;
    a[1] <= a[0];
  end
  assign o = a[1];
endmodule
