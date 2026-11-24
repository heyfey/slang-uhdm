package cfg_pkg;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  parameter pair_t [2:0] LUT = {8'h12, 8'h34, 8'h56};
endpackage
module top(output logic [7:0] q);
  assign q = cfg_pkg::LUT[1];
endmodule
