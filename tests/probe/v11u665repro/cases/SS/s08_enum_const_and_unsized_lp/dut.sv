module dut (input logic [31:0] a, output logic [31:0] o, p);
  typedef enum {E2 = 2, E4 = 4} e_t;
  localparam U = 'd8;
  assign o = {<<E4{a}};
  assign p = {<<U{a}};
endmodule
