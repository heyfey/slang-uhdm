module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  wire [31:0] w = f(1);
  assign o = w;
endmodule
