package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut(input logic [5:0] x, output logic [5:0] y);
  function automatic p::arr_t f(input logic [5:0] k); return k; endfunction
  assign y = f(x);
endmodule
