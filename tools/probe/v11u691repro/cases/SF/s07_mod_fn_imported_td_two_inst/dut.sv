package pk;
  typedef logic [31:0] w_t;
  typedef w_t v_t;
  typedef logic [3:0][7:0] wa_t;
endpackage
module m import pk::*; (input w_t a, output w_t b);
  function automatic w_t mf(input w_t x);
    w_t s;
    s = 32'h9;
    return s | x;
  endfunction
  assign b = mf(a);
endmodule
module dut (input logic [31:0] a, output logic [31:0] b0, b1);
  m u0 (.a(a), .b(b0));
  m u1 (.a(a), .b(b1));
endmodule
