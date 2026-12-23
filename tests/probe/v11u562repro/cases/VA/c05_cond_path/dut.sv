// § specparamIsLocalparam562 (verifier v11u562)
// conditional and ifnone paths
module top(input a, b, output y);
  assign y = a & b;
  specify
    specparam t1 = 1, t2 = 2;
    if (b) (a => y) = t1;
    ifnone (a => y) = t2;
  endspecify
endmodule
