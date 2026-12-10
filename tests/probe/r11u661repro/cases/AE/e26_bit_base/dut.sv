module top(input logic c, output logic [2:0] o);
  if (1) begin : g
    enum bit [2:0] {A, B} s;
    assign s = c ? A : B;
    assign o = s;
  end
endmodule
