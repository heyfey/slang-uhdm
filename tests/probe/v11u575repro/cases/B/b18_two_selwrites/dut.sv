module m ();
  function automatic logic [3:0] F(input logic [2:0] d);
    F = 0;
    F[0] = d[0];
    F[3] = d[2];
  endfunction
  localparam [3:0] C = F(3'b101);
endmodule
module top;
  m u();
endmodule
