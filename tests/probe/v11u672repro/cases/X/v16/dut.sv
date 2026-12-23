module ch(output logic o);
  logic [3:0] arr [4];
  always_comb o = ^(arr.xor() with (item.index[0] ? item : 4'h0));
endmodule
module top(output logic [1:0] o, output logic [1:0] p, output logic [2:0] r);
  ch u0(.o(o[0]));
  ch u1(.o(o[1]));
  ch ua[1:0](.o(p));
  for (genvar i = 0; i < 3; i++) begin : g
    ch u(.o(r[i]));
  end
endmodule
