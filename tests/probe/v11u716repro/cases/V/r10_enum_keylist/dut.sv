package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module top #(parameter pq::arr_t P = '{0: pq::Q2, 1: pq::Q1, 2: pq::Q0}) (input logic i, output logic o);
  assign o = (P[0] == pq::Q2) ? i : 1'b0;
endmodule
