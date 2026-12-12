package pk;
  typedef logic [31:0] w_t;
  typedef w_t v_t;
  typedef logic [3:0][7:0] wa_t;
  function automatic w_t f(input w_t a);
    w_t s;
    if (a[0]) s = 32'h3; else s = 32'h4;
    return s ^ a;
  endfunction
endpackage
module dut import pk::*; (input w_t a, output w_t b [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    assign b[k] = f(a + k);
  end
endmodule
