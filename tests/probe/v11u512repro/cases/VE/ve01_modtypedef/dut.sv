module top();
  typedef enum {IDLE, WAIT[3], DONE} st_t;
  st_t s = WAIT2;
  st_t q = DONE;
endmodule
