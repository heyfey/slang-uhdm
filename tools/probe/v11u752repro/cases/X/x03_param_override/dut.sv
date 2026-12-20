package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = 4'h5;
  function automatic logic [3:0] f(input logic [3:0] x); return ~x; endfunction
endpackage
module s #(parameter logic [3:0] P = 0)(output logic [3:0] y); assign y = P; endmodule
module top(output logic [3:0] m); s #(.P(pk::RSP)) u(.y(m)); endmodule
