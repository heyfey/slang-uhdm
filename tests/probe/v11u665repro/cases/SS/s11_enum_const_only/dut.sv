module dut (input logic [31:0] a, output logic [31:0] o);
  typedef enum {E2 = 2, E4 = 4} e_t;
  assign o = {<<E4{a}};
endmodule
