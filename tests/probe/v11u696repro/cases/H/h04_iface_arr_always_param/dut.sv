interface fi; logic [3:0] v; endinterface
module top #(parameter int P = 1) (input logic [3:0] d, output logic y);
  fi r [3] ();
  always_comb r[P].v[1] = d[1];
  always_comb y = r[P].v[1];
endmodule
