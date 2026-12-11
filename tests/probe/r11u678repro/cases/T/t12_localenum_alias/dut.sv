module dut (input logic [1:0] a, output logic [1:0] y);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t a_t;
  a_t c;
  assign c = a_t'(a);
  assign y = c;
endmodule
