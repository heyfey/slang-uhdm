module top(input logic [7:0] x, output logic [7:0] o1, o2, o3);
  function automatic logic [7:0] f(input logic [7:0] v); return (v > 3) ? 8'd7 : 8'd2; endfunction
  function automatic int g(input int v); return (v > 3) ? 7 : 2; endfunction
  assign o1 = f(x);
  assign o2 = f(8'd5);
  assign o3 = g(1) + g(9);
  always_comb begin : b
    logic [7:0] t;
    t = g(4);
  end
endmodule
