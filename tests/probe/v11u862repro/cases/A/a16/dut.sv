module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  function automatic [3:0] f();
    f = a;
  endfunction
  assign y = f();
endmodule
