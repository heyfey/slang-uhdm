module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  function automatic logic [31:0] f();
    logic [15:0] t;
    return $bits(t)'(1);
  endfunction
  assign a[0] = f();
  assign a[1] = 0;
  assign o = a;
endmodule
