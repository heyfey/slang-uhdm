package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = 4'h5;
  function automatic logic [3:0] f(input logic [3:0] x); return ~x; endfunction
endpackage
module top(input logic [3:0] a, output logic m); assign m = a inside {pk::RSP, 4'h1}; endmodule
