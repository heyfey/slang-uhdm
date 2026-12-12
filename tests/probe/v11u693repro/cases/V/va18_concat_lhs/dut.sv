module dut(input logic [1:0] in, output logic [3:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t c0, c1;
  assign {c0, c1} = {st_t'(in), st_t'(~in)};
  assign out = {c0, c1};
endmodule
