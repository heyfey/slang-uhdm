module top(output logic [7:0] o);
  function automatic int f(int x);
    return x + 1;
  endfunction
  parameter P = f(4) + 1;
  parameter Q = f(f(2));
  assign o = P + Q;
endmodule
