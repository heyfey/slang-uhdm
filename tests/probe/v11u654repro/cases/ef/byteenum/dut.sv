module top;
  typedef enum byte {IDLE = 8'sd5, BUSY} st_t;
  st_t q[3] = '{BUSY, IDLE, BUSY};
endmodule
