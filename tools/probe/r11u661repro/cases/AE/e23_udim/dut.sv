module top(input logic c, output logic o);
  if (1) begin : g
    enum logic {A, B} s [2];
    assign s[0] = c ? A : B;
    assign s[1] = A;
    assign o = s[0];
  end
endmodule
