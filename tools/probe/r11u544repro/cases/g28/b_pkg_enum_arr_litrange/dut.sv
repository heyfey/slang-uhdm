package p;
  typedef enum logic [1:0] {NONE, PAR, MRG} e_t;
  typedef e_t [0:2] a_t;
endpackage
module dut (input logic [1:0] sel, output logic [1:0] o);
  localparam p::a_t UT = {p::PAR, p::MRG, p::NONE};
  assign o = UT[sel];
endmodule
