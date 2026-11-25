module c #(parameter logic [39:0] P = 'h80000000) (output logic [39:0] o);
  assign o = P;
endmodule
module top(output logic [39:0] o1, output logic [39:0] o2);
  c u1(.o(o1));
  c #(.P('h7)) u2(.o(o2));
endmodule
