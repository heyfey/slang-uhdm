package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input p::arr_t x, output logic y);
  function automatic logic g(p::arr_t a); return a[0][0]; endfunction
  assign y = g(x);
endmodule
