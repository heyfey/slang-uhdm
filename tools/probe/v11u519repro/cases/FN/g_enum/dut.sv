module dut(input logic [1:0] a, output logic [1:0] y);
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic e_t f(input logic [1:0] x);
    f = A;
    if (x == 1) f = B;
    if (x == 2) f = C;
  endfunction
  localparam e_t P = f(2);
  assign y = f(a) ^ P;
endmodule
