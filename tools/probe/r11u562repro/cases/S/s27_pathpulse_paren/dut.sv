module top(input a, output y);
  assign y = a;
  specify
    specparam PATHPULSE$a$y = (2);
    (a => y) = 1;
  endspecify
endmodule
