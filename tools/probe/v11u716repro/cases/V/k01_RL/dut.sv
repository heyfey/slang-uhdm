package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module ch #(parameter pq::arr_t P = '{default: pq::Q1}, parameter pq::arr_t R = P) (input logic [2:0] i, output logic [2:0] o);
  localparam pq::arr_t L = '{pq::Q2, pq::Q0, pq::Q1};
  localparam pq::e_t E = P[1];
  for (genvar k = 0; k < 3; k++) begin : g
    localparam pq::arr_t GL = '{default: pq::Q2};
    assign o[k] = (R[k] == L[k]) ? i[k] : 1'b0;
  end
endmodule
module top (input logic [2:0] i, output logic [2:0] o);
  ch #(.P('{pq::Q0, pq::Q1, pq::Q2})) c (.i(i), .o(o));
endmodule
