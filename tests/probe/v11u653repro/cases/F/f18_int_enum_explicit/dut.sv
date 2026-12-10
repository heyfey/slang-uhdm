module top(output logic [7:0] w);
  typedef enum {S0, S1 = 5} st_t;
  assign w[5:0] = S1;
endmodule
