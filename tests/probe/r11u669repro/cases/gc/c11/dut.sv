// single module no instance
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  logic [3:0] t;
  always_comb begin
    t = a & b;
    y = t | a;
  end
endmodule
