package wp;
  parameter logic [135:0] Big = {
    72'({64'h0123_4567_89AB_CDEF, 8'h5A}),
    64'h1122_3344_5566_7788
  };
endpackage
module dut import wp::*; (output logic [135:0] o);
  localparam logic [135:0] L = 136'd0;
  assign o = L;
endmodule
