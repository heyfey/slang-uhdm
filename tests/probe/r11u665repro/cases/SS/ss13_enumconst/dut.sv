module dut (input logic [23:0] a, output logic [23:0] o);
  typedef enum int { SIX = 6 } e_t;
  assign o = {<<SIX{a}};
endmodule
