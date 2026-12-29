module top(input a, output [3:0] z);
  reg [3:0] r;
  always @* begin : b
    logic [3:0] t;
    t = {4{a}};
    r = t;
  end
  assign z = r;
endmodule
