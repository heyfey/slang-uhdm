package wp;
  parameter logic [135:0] Big = {
    72'({64'h0123_4567_89AB_CDEF, 8'h5A}),
    64'h1122_3344_5566_7788
  };
  parameter logic [143:0] Rep = 144'({2{40'hAB_CDEF_0123}});
endpackage
module dut import wp::*; (output logic [15:0] o);
  assign o = Big[15:0];
endmodule
