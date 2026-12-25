package pk;
  (* k = "v" *) function automatic int f(input int x);
    return x + 1;
  endfunction
endpackage
module top(output int y);
  assign y = pk::f(1);
endmodule
