interface fi; logic [3:0] v; endinterface
module top #(parameter int P = 1) (input logic [3:0] d, output logic y);
  fi r [3] ();
  assign r[P].v[0] = d[0];
  assign y = r[0].v[0];
endmodule
