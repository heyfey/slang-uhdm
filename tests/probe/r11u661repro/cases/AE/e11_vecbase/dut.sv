module top(input logic c, output logic [1:0] o);
  if (1) begin : g
    enum logic [1:0] {A, B, C} s;
    assign s = c ? A : C;
    assign o = s;
  end
endmodule
