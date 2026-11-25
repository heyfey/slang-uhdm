package p;
  typedef struct packed { bit u; int unsigned w; } o_t;
  localparam o_t Min = '{u: 1'b0, w: 3};
  localparam o_t Cp = Min;
endpackage
module dut (output logic [32:0] o);
  assign o = p::Cp;
endmodule
