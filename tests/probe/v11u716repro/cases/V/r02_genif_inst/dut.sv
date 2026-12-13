package pq;
  typedef enum logic [1:0] { Q0, Q1, Q2 } e_t;
  typedef e_t [2:0] arr_t;
endpackage
module leaf #(parameter pq::arr_t P = '{2: pq::Q2, default: pq::Q0}) (input logic i, output logic o);
  assign o = (P[2] == pq::Q2) ? i : 1'b0;
endmodule
module top #(parameter int EN = 1) (input logic i, output logic o0, o1);
  if (EN) begin : on
    leaf l (.i(i), .o(o0));
  end
  for (genvar k = 0; k < 1; k++) begin : gg
    leaf l (.i(i), .o(o1));
  end
endmodule
