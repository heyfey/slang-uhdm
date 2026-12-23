// an inout port typed $unit::T
typedef logic [3:0] word_t;
module dut(inout $unit::word_t z, input logic e);
  assign z = e ? 4'h5 : 'z;
endmodule
