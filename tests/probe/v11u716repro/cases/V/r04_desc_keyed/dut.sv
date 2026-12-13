package pq;
  typedef enum logic [2:0] { Q0 = 3'd7, Q1 = 3'd2, Q2 = 3'd4 } e_t;
  typedef e_t [3:0] arr_t;
endpackage
module top #(parameter pq::arr_t P = '{0: pq::Q0, 3: pq::Q2, default: pq::Q1}) (input logic i, output logic o);
  assign o = (P[3] == pq::Q2) ? i : 1'b0;
endmodule
