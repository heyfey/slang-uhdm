module dut #(parameter int unsigned N = 2, parameter int unsigned W = 2)
  (output logic [7:0] o);
  typedef int unsigned tab_t [0:N-1][0:W-1];
  localparam tab_t A = '{'{1, 2}, '{4, 5}};
  assign o = A[1][1];
endmodule
