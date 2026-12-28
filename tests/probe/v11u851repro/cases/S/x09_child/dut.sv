module sub #(parameter [3:0] P = 4'b0101) (output logic [3:0] u);
  assign u = $countones(P);
endmodule
module top(output logic [3:0] u, w);
  sub #(.P(4'b1111)) a (.u(u));
  sub b (.u(w));
endmodule
