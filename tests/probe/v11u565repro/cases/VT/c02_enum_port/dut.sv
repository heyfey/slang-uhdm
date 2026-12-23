// an input and output port typed $unit:: enum
typedef enum logic [1:0] {A0, A1, A2} e_t;
module dut(input $unit::e_t a, output $unit::e_t z);
  assign z = a;
endmodule
