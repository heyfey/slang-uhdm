// § specparamIsLocalparam562
// two real specparams in one declaration, used as rise/fall delays
module top(input a, b, output y);
  specparam tRise = 1.2, tFall = 0.8;
  assign y = a & b;
  specify
    (a => y) = (tRise, tFall);
  endspecify
endmodule
