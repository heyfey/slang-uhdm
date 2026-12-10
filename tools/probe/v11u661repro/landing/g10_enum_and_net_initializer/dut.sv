module top(input logic clk, input logic [3:0] d, output logic o);
  if (1) begin : g
    enum logic [1:0] {A, B} st;
    assign st = d[0] ? B : A;
    wire x = (st == B);
    wire [3:0] y = ~d;
  end
  assign o = g.x ^ g.y[1];
endmodule
