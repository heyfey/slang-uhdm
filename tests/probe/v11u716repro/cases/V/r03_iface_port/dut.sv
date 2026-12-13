package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module top #(parameter pq::arr_t P = '{pq::Q1, pq::Q2, pq::Q0}) (input pq::arr_t a, output pq::arr_t b);
  pq::arr_t v;
  always_comb v = a;
  assign b = v ^ P;
endmodule
