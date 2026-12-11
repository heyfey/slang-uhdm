module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    var x;
    var [3:0] y;
    var signed [3:0] z;
    var logic [3:0] e;
    x = a[0];
    y = a;
    z = a;
    e = a;
    o = y + z + e + x;
  end
endmodule
