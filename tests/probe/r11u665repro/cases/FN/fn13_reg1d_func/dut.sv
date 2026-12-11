module top;
  reg [4:0] foo [0:3];
  function automatic void f();
    foreach (foo[ia]) foo[ia] = ia;
  endfunction
  initial f();
endmodule
