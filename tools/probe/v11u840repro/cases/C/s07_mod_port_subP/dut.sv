module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule
module top #(parameter int P = 5) (input logic [7:0] b);
  logic [7:0] v;
  sub u (.d((P+1)'(b)), .q(v));
endmodule
