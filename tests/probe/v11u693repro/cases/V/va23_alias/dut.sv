module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  typedef st_t st2_t;
  st2_t cur;
  assign cur = st2_t'(in);
  assign out = cur;
endmodule
