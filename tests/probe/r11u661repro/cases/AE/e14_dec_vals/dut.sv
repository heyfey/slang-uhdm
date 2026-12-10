module top(input logic c, output logic [1:0] o);
  if (1) begin : g
    enum logic [1:0] {A = 1, B = 3} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
