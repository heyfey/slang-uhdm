module top(input logic c, output logic o, output logic [1:0] p);
  enum logic [1:0] {X, A, Y} r;
  assign r = A;
  assign p = r;
  if (1) begin : g
    enum logic {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
