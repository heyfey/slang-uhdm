module dut(output [31:0] y);
  parameter A = 16;
  parameter B = 4;
  function automatic int f(int x);
    int t;
    if (x > 2) t = 7;
    else t = 8;
    return t;
  endfunction
  localparam R = A / B;
  localparam L = f(R);
  assign y = L;
endmodule
