module dut #(parameter int P = 1) (input logic [1:0] in, output logic [1:0] out);
  localparam int WD = P + 1;
  typedef enum logic [WD-1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
