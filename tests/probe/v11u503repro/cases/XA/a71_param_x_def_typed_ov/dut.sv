module child #(parameter logic [3:0] Q = 4'bx) (output logic [3:0] o);
  assign o = Q ^ 4'd1;
endmodule
module top(output logic [3:0] o);
  child #(.Q(4'd2)) c(.o(o));
endmodule
