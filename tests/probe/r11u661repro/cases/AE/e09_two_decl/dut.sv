module top(input logic c, output logic o, output logic p);
  if (1) begin : g
    enum logic {A, B} s, t;
    assign s = c ? A : B;
    assign t = c ? B : A;
    assign o = s;
    assign p = t;
  end
endmodule
