module sub #(parameter int P = 1) (output int y);
  function automatic int f(int x);
    int t;
    if (x > 2) t = 7;
    else t = 8;
    return t;
  endfunction
  localparam int L = f(P);
  assign y = L;
endmodule
module dut(output int y1, output int y2);
  sub #(.P(5)) u1(.y(y1));
  sub #(.P(f2(1))) u2(.y(y2));
  function automatic int f2(int x);
    int k;
    k = 2;
    return k + x;
  endfunction
endmodule
