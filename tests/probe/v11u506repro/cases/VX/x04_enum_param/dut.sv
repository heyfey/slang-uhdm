// v11u506 VX/x04_enum_param: attack grid of pass 506 (size cast by an enum-typed parameter).
// The grid and its README: tools/probe/v11u506repro/README.md.
typedef enum int {E4 = 4, E8 = 8} e_t;
module dut #(parameter e_t W = E8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
