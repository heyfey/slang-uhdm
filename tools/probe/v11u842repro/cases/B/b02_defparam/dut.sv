module leaf #(parameter K = 2, parameter M = {4{1'b0}}) (input [K-1:0] in, output out);
  assign out = M[in];
endmodule
module top(input [1:0] in, output out);
  leaf u (.in(in), .out(out));
  defparam u.M = 4'b0110;
endmodule
