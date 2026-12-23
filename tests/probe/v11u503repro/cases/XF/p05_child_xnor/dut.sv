module child #(parameter int W = 1) (output logic [7:0] o);
  assign o = (8'd1 ~^ 8'd2) ^ W;
endmodule
module top(output logic [7:0] o);
  child #(.W(3)) c(.o(o));
endmodule
