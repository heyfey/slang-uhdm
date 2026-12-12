interface fi; logic [3:0] v; endinterface
module top #(parameter int P = 1) (input logic [3:0] d, output logic y, z);
  fi r [3] ();
  assign r[P].v = d;
  assign y = r[ P ].v[0];
  assign z = r [P].v[1];
endmodule
