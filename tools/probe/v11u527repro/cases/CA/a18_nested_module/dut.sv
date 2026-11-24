module outer;
  module inner(input logic [3:0] a, b [1:0]);
  endmodule
  inner u(.a(4'd1), .b(4'd2));
endmodule
