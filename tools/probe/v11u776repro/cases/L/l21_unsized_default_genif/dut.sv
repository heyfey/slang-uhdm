module top(input logic [3:0] a, output logic [3:0] z);
  function automatic logic [3:0] f (logic [3:0] x, logic [3:0] y = 2); return x + y; endfunction
  if (1) begin : g
    assign z = (f(a));
  end
endmodule
