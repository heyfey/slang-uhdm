interface ifc(input logic [1:0] in);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
endinterface
module dut(input logic [1:0] in, output logic [1:0] out);
  ifc i0 (.in(in));
  assign out = i0.cur;
endmodule
