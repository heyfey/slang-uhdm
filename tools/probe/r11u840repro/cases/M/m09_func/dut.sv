module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  function automatic logic [31:0] f(input int k);
    return $bits(a[k])'(k);
  endfunction
  assign a[0] = f(1);
  assign a[1] = 0;
  assign o = a;
endmodule
