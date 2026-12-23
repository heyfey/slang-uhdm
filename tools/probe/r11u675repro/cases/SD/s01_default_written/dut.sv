module dut(output logic [3:0] lo);
  struct {
    bit [3:0] lo = 4'h5;
    bit [3:0] hi;
  } p1;
  initial p1.lo = 4'h7;
  assign lo = p1.lo;
endmodule
