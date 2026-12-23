module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef T [1:0] t2_t;
  function automatic t2_t f(input t2_t x);
    t2_t l;
    l = x;
    return l;
  endfunction
  logic [15:0] s;
  always_comb s = f(16'h1);
endmodule
