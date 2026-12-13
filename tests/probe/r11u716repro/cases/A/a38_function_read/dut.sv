package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
module dut (output logic [1:0] y);
  localparam p::arr_t L = '{p::C, p::B, p::A};
  function automatic logic [1:0] f(int i);
    return L[i];
  endfunction
  assign y = f(1);
endmodule
