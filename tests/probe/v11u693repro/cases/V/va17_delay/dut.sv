module dut(input logic [1:0] in, output logic [1:0] out);
  localparam int D = 1;
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign #D cur = st_t'(in);
  assign out = cur;
endmodule
