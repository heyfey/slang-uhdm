module top(output logic [31:0] o);
  function automatic int f(int a, int b = 1);
    return a & b;
  endfunction
  logic b;
  wire w;
  assign b = f(0);
  assign w = f(1);
  assign o = {b, w};
endmodule
