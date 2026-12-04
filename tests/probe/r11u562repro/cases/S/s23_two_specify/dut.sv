// § specparamIsLocalparam562
// two specify blocks, one specparam each
module top(input a, b, output y, z);
  assign y = a;
  assign z = b;
  specify
    specparam t1 = 1;
    (a => y) = t1;
  endspecify
  specify
    specparam t2 = 2;
    (b => z) = t2;
  endspecify
endmodule
