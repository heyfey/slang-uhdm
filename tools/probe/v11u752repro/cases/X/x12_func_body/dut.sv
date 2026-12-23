package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = 4'h5;
  function automatic logic [3:0] f(input logic [3:0] x); return ~x; endfunction
endpackage
module top(output logic [3:0] m); function automatic logic [3:0] g(); return pk::RSP; endfunction assign m = g(); endmodule
