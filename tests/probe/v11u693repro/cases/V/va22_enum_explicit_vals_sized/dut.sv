module dut(input logic [3:0] in, output logic [3:0] out);
  localparam int N = 4;
  typedef enum logic [N-1:0] { IDLE = 4'h1, RUN = 4'h2, DONE = 4'h8 } st_t;
  st_t cur;
  assign cur = st_t'(in & 4'hB);
  assign out = cur;
endmodule
