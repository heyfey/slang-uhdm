package pkg;
  parameter int P = 5;
endpackage
module top(output int a);
  function automatic int inc(int x);
    return x + 1;
  endfunction
  assign a = inc(pkg::P);
endmodule
