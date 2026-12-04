// § specparamIsLocalparam562 (verifier v11u562)
// two declarators on two lines, then __LINE__ and __FILE__
module top(input a, output y);
  specparam d = 1,
    e = 2;
  initial $display("%0d %s", `__LINE__, `__FILE__);
  assign y = a;
endmodule
