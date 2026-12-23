module dut(input logic [1:0] in, output byte out);
  typedef enum byte { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
