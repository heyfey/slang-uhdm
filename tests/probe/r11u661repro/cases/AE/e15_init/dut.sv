module top(input logic c, output logic o);
  if (1) begin : g
    enum logic {A, B} s = B;
    always_comb s = c ? A : B;
    assign o = s;
  end
endmodule
