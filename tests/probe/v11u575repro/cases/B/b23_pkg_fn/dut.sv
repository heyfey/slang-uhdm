package p;
  function automatic logic [3:0] F(input logic [2:0] d);
    F = 0;
    F[2] = d[0];
  endfunction
endpackage
module m ();
  localparam [3:0] C = p::F(3'b101);
endmodule
module top;
  m u();
endmodule
