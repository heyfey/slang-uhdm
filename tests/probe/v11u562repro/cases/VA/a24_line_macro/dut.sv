// § specparamIsLocalparam562 (verifier v11u562)
// two declarators on two lines, then __LINE__
module top(input a, output y);
  specparam d = 1,
    e = 2;
  initial $display("%0d", `__LINE__);
  assign y = a;
endmodule
