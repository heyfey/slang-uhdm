module top(input a, output y);
  specparam d = 1;
  assign y = a;
  specify
    specparam t = d;
    (a => y) = t;
  endspecify
endmodule
