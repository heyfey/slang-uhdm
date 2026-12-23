// § specparamIsLocalparam562 (verifier v11u562)
// child with a block specparam instantiated in a generate loop
module ch(input a, output y);
  specify
    specparam d = 2;
    (a => y) = d;
  endspecify
  assign y = a;
endmodule
module top(input [1:0] a, output [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    ch u(a[i], y[i]);
  end
endmodule
