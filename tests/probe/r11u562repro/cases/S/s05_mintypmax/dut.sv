// § specparamIsLocalparam562
// a min:typ:max specparam value
module top(input a, output y);
  specparam t = 1:2:3;
  assign y = a;
  specify
    (a => y) = t;
  endspecify
endmodule
