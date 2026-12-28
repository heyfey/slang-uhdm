module top (output logic [3:0] lo_o);
parameter c = 4'h5;
struct {
  bit [3:0] lo = c;
  bit [3:0] hi;
} p1;
  assign lo_o = p1.lo + 4'd1;
endmodule
