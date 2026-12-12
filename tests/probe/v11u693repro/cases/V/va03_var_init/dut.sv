module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur = st_t'(2'd1);
  assign out = cur;
endmodule
