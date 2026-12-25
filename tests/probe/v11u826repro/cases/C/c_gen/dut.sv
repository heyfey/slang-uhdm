package c_pkg;
  typedef logic [3:0] c_t;
  typedef struct packed { logic v; c_t c; } s_t;
  parameter s_t P = '{v: 1'b1, c: 4'h3};
endpackage
module sub import c_pkg::*; (output logic o);
  assign o = P.v;
endmodule
module top (output logic o);
  logic [2:0] w;
  for (genvar g = 0; g < 3; g++) begin : gl
    sub u (.o(w[g]));
  end
  assign o = ^w;
endmodule
