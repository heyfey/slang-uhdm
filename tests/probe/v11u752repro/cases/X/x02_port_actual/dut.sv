package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = 4'h5;
  function automatic logic [3:0] f(input logic [3:0] x); return ~x; endfunction
endpackage
module s(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top(output logic [3:0] m); s u(.x(pk::RSP), .y(m)); endmodule
