module dut (output logic [3:0] q [4]);
  typedef int unsigned t_t [1][4];
  localparam t_t P = '{'{1, 0, 3, 2}};
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
