module top(input logic [3:0] a, output logic [3:0] z);
  function automatic logic [3:0] f (logic [3:0] x, logic [3:0] y = 4'd2); return x + y; endfunction
  genvar i;
  for (i = 0; i < 3; i++) begin : g
    logic [3:0] w;
    assign w = (f(a));
  end
  assign z = a;
endmodule
