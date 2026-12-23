module child #(parameter N = 8) ();
  function automatic int vb(input int value); return (value == 1) ? 1 : $clog2(value); endfunction
  localparam W = vb(N);
  wire [W-1:0] w;
endmodule
module top();
  child #(1) u1();
  child #(16) u2();
  child u3();
endmodule
