module dut(input logic [3:0] a, output logic [7:0] y);
  function automatic logic [3:0] f(input logic [3:0] x);
    f = 4'd0;
    f = f ^ x;
  endfunction
  function automatic logic [7:0] g(input logic [3:0] x);
    g = 8'd0;
    g = g + f(x);
  endfunction
  localparam logic [7:0] P = g(4'd5);
  assign y = g(a) + P;
endmodule
