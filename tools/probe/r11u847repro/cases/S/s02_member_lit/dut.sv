module top (output logic [3:0] o);
  struct {
    bit [3:0] lo = 4'h5;
    bit [3:0] hi;
  } p1;
  assign o = p1.lo;
endmodule
