module sub #(parameter int P = 1) (output int y);
  function automatic int f(int x);
    int t;
    if (x > 2) t = 7;
    else t = 8;
    return t;
  endfunction
  assign y = f(P + 1);
endmodule
module dut(output int y1);
  sub #(.P(5)) u1(.y(y1));
endmodule
