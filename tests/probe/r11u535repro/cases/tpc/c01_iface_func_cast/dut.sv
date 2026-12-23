interface sel #(parameter int W = 8, parameter type T = logic [W-1:0]);
  function automatic T f(logic [31:0] v);
    return T'(v);
  endfunction
endinterface
module dut(input logic [31:0] a, output logic [31:0] y0, output logic [15:0] y1);
  typedef logic [31:0] w_t;
  sel #(.T(w_t)) u0();
  sel #(.W(16)) u1();
  assign y0 = u0.f(a);
  assign y1 = u1.f(a);
endmodule
