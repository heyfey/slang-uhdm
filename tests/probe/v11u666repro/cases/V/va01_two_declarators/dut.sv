module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    var [3:0] x, y;
    x = a;
    y = ~a;
    o = x ^ y;
  end
endmodule
