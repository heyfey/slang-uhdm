module top (input logic [3:0] x, output logic [3:0] lo_o);
parameter c = 4'h5;
struct {
  bit [3:0] lo = c;
  bit [3:0] hi;
} p1;
  always_comb p1.lo = x;
  assign lo_o = p1.lo;
endmodule
