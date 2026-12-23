package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [0:2] arr_t;
endpackage
module m #(parameter pq::arr_t A = '{default: pq::Q1}, parameter pq::arr_t B = '{pq::Q2, pq::Q0, pq::Q1})
  (input logic [2:0] i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam pq::arr_t G = '{default: pq::Q2};
    assign o[k] = (A[k] == B[k]) ? i[k] : 1'b0;
  end
endmodule
module n #(parameter pq::arr_t A = '{pq::Q0, pq::Q1, pq::Q2}) (input logic [2:0] i, output logic [2:0] o);
  assign o = i;
endmodule
module top (input logic [2:0] i, output logic [2:0] o0, o1, o2);
  m u0 (.i(i), .o(o0));
  m u1 (.i(i), .o(o1));
  n v0 (.i(i), .o(o2));
endmodule
