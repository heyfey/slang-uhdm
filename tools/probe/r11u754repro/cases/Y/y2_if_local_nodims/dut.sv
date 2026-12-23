interface sel #(
  parameter int W = 8,
  parameter type T = logic [W-1:0],
  parameter int N = 2
);
  function automatic T pass(T data);
    T d;
    d = data;
    return d;
  endfunction
endinterface
module top;
  sel s();
endmodule
