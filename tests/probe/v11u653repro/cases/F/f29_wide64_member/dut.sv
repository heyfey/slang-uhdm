module top(output logic [63:0] w);
  typedef enum logic [63:0] {W0, WT = 64'hF000_0000_0000_0001} wd_t;
  assign w[63:0] = WT;
endmodule
