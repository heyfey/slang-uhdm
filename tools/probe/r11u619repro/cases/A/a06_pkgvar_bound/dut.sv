package pq; parameter int W = 5; logic [W-1:0] pv; endpackage
module top (output logic z);
  assign z = pq::pv[0];
endmodule
