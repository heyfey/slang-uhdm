module dut (output logic [1:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t ea_t [3];
  ea_t a;
  assign a = '{A, B, C};
  assign o = a[2];
endmodule
