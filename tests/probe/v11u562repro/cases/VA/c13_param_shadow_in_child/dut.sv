// § specparamIsLocalparam562 (verifier v11u562)
// child specparam named like the parent's parameter
module ch(input a, output y);
  specparam W = 3;
  assign y = a;
endmodule
module top #(parameter W = 8)(input a, output y);
  ch u(a, y);
endmodule
