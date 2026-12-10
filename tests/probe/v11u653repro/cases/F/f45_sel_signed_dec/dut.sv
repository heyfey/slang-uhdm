module top(output logic [7:0] w);
  typedef enum logic signed [7:0] {DA = 8'sd5, DB = 8'sd6} d_t;
  assign w[7:0] = DA;
endmodule
