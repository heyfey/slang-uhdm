module top(output logic [3:0] y, output logic b, output logic [1:0] p);
  typedef enum logic [7:0] {IDLE = 8'h3c, RUN = 8'ha5} st_t;
  assign y = RUN[7:4];
  assign b = IDLE[2];
  assign p = RUN[1 +: 2];
endmodule
