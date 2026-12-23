module m ();
  function automatic logic signed [3:0] F(input logic [2:0] d);
    F = 0;
    F[3] = d[0];
  endfunction
  localparam logic signed [3:0] C = F(3'b101);
endmodule
module top;
  m u();
endmodule
