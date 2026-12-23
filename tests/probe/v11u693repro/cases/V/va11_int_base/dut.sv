module dut(input logic [1:0] in, output int out);
  typedef enum int { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
