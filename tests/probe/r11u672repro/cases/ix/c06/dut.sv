module dut(output logic x);
  typedef enum logic [1:0] {A, B, C} e_t;
  e_t e;
  always_comb x = e.next[0];
endmodule
