interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  r_t q [0:3];
  logic [7:0] v;
endinterface

module sub #(parameter int P = 1) (ifc p, output logic [3:0] o);
  localparam int K = 2;
  for (genvar g = 0; g < 3; g++) begin : gl
    assign o[g] = p.q[0   ].n;
  end
endmodule

module top (output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
