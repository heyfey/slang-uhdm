module sub #(parameter int K = 1)(output logic o);
  localparam bit [K:-K] P = '1;
  assign o = P[0];
endmodule
module top(output logic o1, output logic o2, output logic o3);
  sub #(.K(1)) a(.o(o1));
  sub #(.K(2)) b(.o(o2));
  sub c(.o(o3));
  defparam c.K = 3;
endmodule
