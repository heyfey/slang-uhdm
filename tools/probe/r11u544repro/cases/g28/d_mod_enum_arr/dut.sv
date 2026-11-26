module dut (input logic [1:0] sel, output logic [1:0] o);
  typedef enum logic [1:0] {NONE, PAR, MRG} e_t;
  typedef e_t [0:2] a_t;
  localparam a_t UT = {PAR, MRG, NONE};
  assign o = UT[sel];
endmodule
