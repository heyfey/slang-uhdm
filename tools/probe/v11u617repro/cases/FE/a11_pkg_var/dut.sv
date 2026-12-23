package pq; parameter int W = 5; logic [W-1:0] pv; endpackage
module top (output logic z);
  always_comb begin z = 0; foreach (pq::pv[k]) z ^= pq::pv[k]; end
endmodule
