interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  localparam int A [0:1] = '{1, 2};
  r_t q [0:3];
  logic [7:0] v;
  logic [3:0] m [0:3][0:1];
endinterface

module sub (ifc p, output logic o);
  assign o = p.q[2'd1].n;
endmodule
module top (output logic [2:0] o);
  ifc i ();
  for (genvar g = 0; g < 3; g++) begin : gg
    sub u (.p(i), .o(o[g]));
  end
endmodule
