module m ();
  function automatic logic [3:0] F(input logic [2:0] d);
    logic [3:0] t;
    t = 4'b0000;
    t[2] = d[0];
    return t;
  endfunction
  localparam [3:0] C = F(3'b101);
endmodule
module top;
  m u();
endmodule
