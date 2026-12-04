// § specparamIsLocalparam562 (verifier v11u562)
// second specify block reads the first block's specparam
module top(input a, b, output y, z);
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
  specify
    specparam u = 3;
    (b => z) = (t, u);
  endspecify
  assign y = a;
  assign z = b;
endmodule
