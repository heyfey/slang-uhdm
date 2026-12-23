module m #(parameter N = 2) (output logic [7:0] o);
  function automatic int f(int x);
    return x * 3;
  endfunction
  parameter P = f(N);
  assign o = P;
endmodule
module top;
  logic [7:0] o1, o2;
  m #(.N(1)) u1(o1);
  m #(.N(4)) u2(o2);
endmodule
