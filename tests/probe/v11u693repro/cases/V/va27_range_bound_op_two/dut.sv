module dut(input logic [3:0] in, output logic [3:0] out);
  localparam int A = 2, B = 2;
  typedef enum logic [A+B-1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
