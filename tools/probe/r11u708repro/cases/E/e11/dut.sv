package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [5:0] flat_t;
endpackage

interface ifc;
  for (genvar g = 0; g < 1; g++) begin : gg
    localparam q2::row_t UT = 6'b010101;
  end
  logic [5:0] d;
endinterface

module top (output logic [5:0] o);
  ifc i ();
  assign o = i.d;
endmodule
