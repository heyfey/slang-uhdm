package wp;
  parameter logic [135:0] Big = {
    72'({64'h0123_4567_89AB_CDEF, 8'h5A}),
    64'h1122_3344_5566_7788
  };
  parameter logic [143:0] Rep = 144'({2{40'hAB_CDEF_0123}});
endpackage
module leaf #(parameter logic [15:0] D = '0) (output logic [15:0] q);
  assign q = D;
endmodule
module mid #(parameter logic [135:0] M = '0) (output logic [15:0] q);
  localparam int N = 3;
  leaf #(.D(M[N*8 +: 16])) u (.q(q));
endmodule
module dut (output logic [15:0] q);
  mid #(.M(wp::Big)) m (.q(q));
endmodule
