module sub(input logic c, output logic o);
  if (1) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
module top(input logic c, output logic o, output logic p);
  sub u1(.c(c), .o(o));
  sub u2(.c(c), .o(p));
endmodule
