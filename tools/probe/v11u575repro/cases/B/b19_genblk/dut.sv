module m ();
  function automatic logic [3:0] F(input logic [2:0] d);
    F = 0;
    F[2] = d[0];
  endfunction
  if (1) begin : g
    localparam [3:0] C = F(3'b101);
    logic [C:0] q;
  end
endmodule
module top;
  m u();
endmodule
