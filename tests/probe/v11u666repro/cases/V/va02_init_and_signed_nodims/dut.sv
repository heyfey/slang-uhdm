module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    var signed s = a[0];
    var [3:0] x = a;
    o = x + {3'd0, s};
  end
endmodule
