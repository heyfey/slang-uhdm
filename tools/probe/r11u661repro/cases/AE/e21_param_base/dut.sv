module top #(parameter int W = 2) (input logic c, output logic [W-1:0] o);
  if (1) begin : g
    enum logic [W-1:0] {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
