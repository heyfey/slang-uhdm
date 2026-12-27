`define LD localparam int X = 1; localparam int I = 2;
module top(output logic [7:0] o);
  function automatic int f;
    input int a;
    localparam int X = 1; localparam int I = 2;
    return a + X + I;
  endfunction
  assign o = 8'd0;
endmodule
