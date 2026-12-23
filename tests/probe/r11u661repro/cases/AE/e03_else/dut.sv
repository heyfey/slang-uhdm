module top(input logic c, output logic o);
  if (0) begin : g0
    assign o = c;
  end else begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
