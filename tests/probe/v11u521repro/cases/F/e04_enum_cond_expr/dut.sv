module dut(output int y);
  typedef enum {X0, X1, X2} e_t;
  function automatic int n(int g);
    int t;
    if (X1 == g) t = 1;
    else t = 4;
    return t;
  endfunction
  parameter P = n(1);
  assign y = P;
endmodule
