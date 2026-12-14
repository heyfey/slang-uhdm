module dut #(parameter int unsigned N = 1, parameter int unsigned W = 1)
  (output logic [7:0] o);
  typedef int unsigned tab_t [N+1][W*2];
  localparam tab_t A = '{'{1, 2}, '{4, 5}};
  assign o = A[1][1];
endmodule
