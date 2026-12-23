package xk;
  typedef logic [3:0] q_t;
  function automatic q_t twist(q_t m); return {m[0], m[3:1]}; endfunction
  function automatic q_t keep(q_t z); return z; endfunction
endpackage
module dut import xk::*; (input q_t a, input q_t b, input logic c, output q_t y, output logic [7:0] y8);
  localparam q_t K = 4'd5;
  function automatic q_t loc(q_t v); return v ^ 4'd1; endfunction
  assign y = loc(a) ^ 4'd1;
endmodule
