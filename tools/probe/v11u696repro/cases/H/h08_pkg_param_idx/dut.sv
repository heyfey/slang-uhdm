package pk; parameter int Q = 1; endpackage
interface fi; logic [3:0] v; endinterface
module top (input logic [3:0] d, output logic y);
  fi r [3] ();
  assign r[pk::Q].v = d;
  assign y = r[pk::Q].v[0];
endmodule
