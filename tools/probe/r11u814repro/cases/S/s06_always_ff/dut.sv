module mid #(parameter P = 3) (input b, output logic [15:0] o);
  always @(posedge b) o <= {1'b1 << P, 1'b0};
endmodule

module top(input b, output [15:0] o);
  mid #(.P(8)) m(b, o);
endmodule
