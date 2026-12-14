module leaf #(parameter logic [1:0][3:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module mid #(parameter logic [1:0][3:0] C = {4'h1, 4'h2}) (output logic [7:0] o);
  leaf #(.P(C)) u (.o(o));
endmodule
module top (output logic [7:0] a, b, c);
  mid m0 (.o(a));
  mid #(.C({4'hA, 4'hB})) m1 (.o(b));
  mid #(.C(8'h55)) m2 (.o(c));
endmodule
