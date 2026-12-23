module m (output logic [31:0] o0, o1, o2, o3, o4, o5, o6);
  function automatic int f0(int a);
    int nn;
    nn = a;
    nn += 2;
    nn -= 1;
    return nn;
  endfunction
  function automatic int f1(int a, int b);
    int nn;
    nn = 1;
    nn *= b;
    nn += a;
    return nn;
  endfunction
  function automatic logic [7:0] f2(logic [7:0] a);
    logic [7:0] t;
    t = 8'd12;
    t /= a;
    return t;
  endfunction
  function automatic int f3(int a);
    int nn;
    int k;
    k = 5;
    nn = a;
    nn += k;
    return nn;
  endfunction
  function automatic int f4(int a);
    int nn;
    nn = 0;
    for (int i = 0; i < 3; i++) nn += a;
    return nn;
  endfunction
  function automatic int f5(int a);
    int nn;
    nn = a;
    nn += (a > 2) ? 10 : 20;
    return nn + 0;
  endfunction
  assign o0 = f0(3);
  assign o1 = f1(4, 5);
  assign o2 = f2(8'd3);
  assign o3 = f3(7);
  assign o4 = f4(2);
  assign o5 = f5(3);
  assign o6 = f0(1) + f1(2, 3);
endmodule
