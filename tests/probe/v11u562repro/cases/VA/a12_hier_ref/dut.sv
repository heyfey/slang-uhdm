// § specparamIsLocalparam562 (verifier v11u562)
// hierarchical reference to a child's specparam
module ch(input a, output y);
  specparam d = 5;
  assign y = a;
endmodule
module top(input a, output y);
  ch u(a, y);
  initial $display(u.d);
endmodule
