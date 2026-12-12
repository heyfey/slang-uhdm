module dut(input logic [2:0] in, output logic [2:0] out);
  typedef enum logic signed [2:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
