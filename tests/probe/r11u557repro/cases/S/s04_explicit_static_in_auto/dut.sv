// § requireConstantEval557: an explicitly `static` local in an automatic function
module dut (output [31:0] y);
  function automatic int f(input int d);
    static int t;
    t = d + 5;
    return t;
  endfunction
  assign y = f(2);
endmodule
