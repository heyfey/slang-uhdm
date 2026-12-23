module child #(parameter A = 8'd6 ^ 8'd3) (output logic [7:0] o);
  assign o = A;
endmodule
module top(output logic [7:0] o1, o2);
  child c1(.o(o1));
  child #(.A(8'd9 ^ 8'd1)) c2(.o(o2));
endmodule
