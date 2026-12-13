package pk;
  function automatic int f(input int n);
    return 32'd5;
  endfunction
endpackage
module m #(parameter int P = pk::f(1)) (output int s);
  assign s = P;
endmodule
module dut (output int s);
  m u (.s);
endmodule
