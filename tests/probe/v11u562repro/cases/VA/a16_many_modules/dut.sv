// § specparamIsLocalparam562 (verifier v11u562)
// one module of four has a specparam
module m1 #(parameter P = 1)(input a, output y);
  localparam L = P + 1;
  assign y = a;
endmodule
module m2(input a, output y);
  specify
    specparam tp = 3;
    (a => y) = tp;
  endspecify
  assign y = a;
endmodule
module m3(input a, output y);
  parameter Q = 4;
  assign y = a;
endmodule
module top(input a, output y);
  wire w1, w2;
  m1 #(5) u1(a, w1);
  m2 u2(w1, w2);
  m3 u3(w2, y);
endmodule
