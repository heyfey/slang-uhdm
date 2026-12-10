module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  logic [f(2)-1:0] v;
  assign v = '1;
  assign o = v;
endmodule
