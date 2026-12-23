module top #(parameter type T = logic [3:0])(input T a, output T y);
  function automatic T f(T x);
    localparam T K = T'(1);
    T r;
    r = x + K;
    return r;
  endfunction
  assign y = f(a);
endmodule
