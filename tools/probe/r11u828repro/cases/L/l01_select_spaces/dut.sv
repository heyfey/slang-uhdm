interface ifc;
  typedef struct packed {
    logic n;
    logic s;
  } r_t;
  localparam int D = 1;
  r_t q [0:D];
endinterface

module top (output logic a, output logic b);
  ifc i ();
  assign a = i.q[0    ].n;
  assign b = i.q[i.D].s;
endmodule
