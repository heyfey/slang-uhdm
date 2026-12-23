module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  for (genvar g = 0; g < 2; g++) begin : gl
    leaf #(.T(s_t)) u (.i(i[4*g +: 4]), .o(o[4*g +: 4]));
  end
endmodule
