package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module top (input logic [2:0] i, output logic [2:0] o);
  localparam pq::arr_t L = '{pq::Q2, pq::Q0, pq::Q1};
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k] = (L[k] == pq::Q1) ? i[k] : 1'b0;
  end
endmodule
