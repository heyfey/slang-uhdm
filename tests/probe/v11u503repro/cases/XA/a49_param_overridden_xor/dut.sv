module child #(parameter A = 1, B = 2) (output logic [7:0] o);
  assign o = A ^ B;
endmodule
module top(output logic [7:0] o);
  child #(.A(8'd12)) c(.o(o));
endmodule
