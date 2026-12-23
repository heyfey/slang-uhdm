module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef e_t [1:0][1:0] e22_t;
  e22_t s;
endmodule
