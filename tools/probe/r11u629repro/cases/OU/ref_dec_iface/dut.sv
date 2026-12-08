interface c #(parameter A = 2, parameter B = A) ();
  logic [7:0] q;
  assign q = 8'(B);
endinterface
module top(output [7:0] o1);
  c #(.B(2)) u1();
  assign o1 = u1.q;
endmodule
