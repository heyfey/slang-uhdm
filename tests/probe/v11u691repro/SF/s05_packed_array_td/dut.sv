package pk;
  typedef logic [31:0] w_t;
  typedef w_t v_t;
  typedef logic [3:0][7:0] wa_t;
  function automatic wa_t f(input wa_t a);
    wa_t s;
    s = 32'h01020304;
    return s ^ a;
  endfunction
endpackage
module dut import pk::*; (input wa_t a, output wa_t b);
  assign b = f(a);
endmodule
