module sub #(parameter int K = 1)(output logic o);
  localparam bit [1:-1] P = '1;
  assign o = P[0] & (K > 0);
endmodule
module top(output logic o1, output logic o2);
  sub #(.K(1)) a(.o(o1));
  sub #(.K(2)) b(.o(o2));
endmodule
