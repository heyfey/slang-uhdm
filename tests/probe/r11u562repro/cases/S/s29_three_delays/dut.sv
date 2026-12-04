// § specparamIsLocalparam562
// a module specparam read three times in a path delay
module top(input a, output y);
  specparam t = 2;
  assign y = a;
  specify
    (a => y) = (t, t, t);
  endspecify
endmodule
