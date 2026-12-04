// § specparamIsLocalparam562
// a real specparam in the module body
module top(input a, output y);
  specparam d = 2.5;
  assign y = a;
endmodule
