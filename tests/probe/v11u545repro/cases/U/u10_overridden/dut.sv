module sub #(parameter logic [7:0] T [2] = '{8'h1, 8'h2}) (output logic [7:0] o);
  assign o = T[1];
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  sub #(.T('{8'hA0, 8'hB0})) u1 (.o(o));
  sub u2 (.o(p));
endmodule
