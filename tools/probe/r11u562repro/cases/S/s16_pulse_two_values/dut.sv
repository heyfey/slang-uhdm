module top(input a, output y);
  assign y = a;
  specify
    specparam PATHPULSE$ = (3, 4);
    (a => y) = 1;
  endspecify
endmodule
