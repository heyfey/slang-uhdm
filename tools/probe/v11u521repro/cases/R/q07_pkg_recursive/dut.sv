package p;
  function automatic int fact(int n);
    int t;
    if (n <= 1) t = 1;
    else t = n * fact(n - 1);
    return t;
  endfunction
endpackage
module dut(output int y);
  localparam int P = p::fact(5);
  assign y = P;
endmodule
