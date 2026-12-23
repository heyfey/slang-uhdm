package ep;
  parameter int N = 21;
  parameter int W = $clog2(N);
endpackage
module dut import ep::*; (output logic [W-1:0] o);
  assign o = 0;
endmodule
