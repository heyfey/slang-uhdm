module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  typedef struct packed { st_t s; logic v; } pk_t;
  pk_t r;
  assign r.s = st_t'(in);
  assign r.v = 1'b1;
  assign out = r.s;
endmodule
