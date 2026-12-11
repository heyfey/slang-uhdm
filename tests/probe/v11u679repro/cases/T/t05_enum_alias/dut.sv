module dut #(parameter type T = logic [7:0], parameter N = 2)(output logic [31:0] o);
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef e_t ea_t;
  ea_t s;
endmodule
