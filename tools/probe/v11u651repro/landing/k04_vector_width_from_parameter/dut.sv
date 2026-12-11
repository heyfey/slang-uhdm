module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam int W = 8;
  localparam logic [W-1:0] P = f(1);
  assign o = P;
endmodule
