module top(input int i, output logic [31:0] y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  logic [g(1)-1:0] v;
  assign v = i;
  assign y = v;
endmodule
