module dut (output int q);
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef e_t t_t [3];
  localparam t_t P = '{A0, A1, A2};
  assign q = P[1];
endmodule
