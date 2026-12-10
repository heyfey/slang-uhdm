package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  function automatic arr_t f(logic a); return '{A, B, C}; endfunction
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
