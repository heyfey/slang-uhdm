package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module top (input logic [2:0] i, output logic [2:0] o);
  localparam pq::arr_t L = '{pq::Q2, pq::Q0, pq::Q1};
  assign o[0] = (L[0] == pq::Q1) ? i[0] : 1'b0;
  assign o[1] = (L[1] == pq::Q0) ? i[1] : 1'b0;
  assign o[2] = (L[2] == pq::Q1) ? i[2] : 1'b0;
endmodule
