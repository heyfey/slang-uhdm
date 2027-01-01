module t(input [9:0] c);
  function integer a(input integer b);
    a = b + 1;
  endfunction
  localparam f = 5;
  wire [a(f)-1:0] d;
  assign d = c[a(f)-1:0];
endmodule
