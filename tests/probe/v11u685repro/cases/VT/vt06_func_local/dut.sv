interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  a_t a;
  function automatic a_t f(input a_t x);
    a_t y;
    y = ~x;
    return y;
  endfunction
endinterface
module dut (input logic [7:0] d, output logic [7:0] q);
  bif i();
  assign i.a = i.f(d);
  assign q = i.a;
endmodule
