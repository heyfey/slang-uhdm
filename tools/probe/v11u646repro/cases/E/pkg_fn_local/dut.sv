package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  function automatic logic f(logic a); arr_t l; l = '0; return l[0][0] ^ a; endfunction
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
