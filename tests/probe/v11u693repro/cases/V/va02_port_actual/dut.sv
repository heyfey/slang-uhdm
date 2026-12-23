module sub(input logic [1:0] e, output logic [1:0] o);
  assign o = e;
endmodule
module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  sub s0 (.e(st_t'(in)), .o(out));
endmodule
