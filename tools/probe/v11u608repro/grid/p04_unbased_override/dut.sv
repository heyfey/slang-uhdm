module sub #(parameter logic [3:0] P = '0) (output logic [3:0] o); assign o = P; endmodule
module top (output logic [3:0] a, b, c);
  sub #(.P('1)) s1(.o(a));
  sub #(.P('0)) s2(.o(b));
  sub s3(.o(c));
endmodule
