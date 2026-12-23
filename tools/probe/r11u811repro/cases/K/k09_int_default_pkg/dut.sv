package p;
  localparam int K = 5;
  localparam int TBL [3] = '{default: K};
endpackage
module dut(output logic [7:0] o);
  assign o = p::K;
endmodule
