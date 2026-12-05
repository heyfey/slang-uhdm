module m #(parameter int S = 1) ();
  function automatic logic [3:0] F(input logic [2:0] d);
    F = 0;
    F[S] = d[0];
  endfunction
  localparam [3:0] C = F(3'b101);
endmodule
module top;
  m #(.S(1)) u1();
  m #(.S(3)) u2();
endmodule
