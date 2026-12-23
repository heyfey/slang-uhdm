module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  logic [3:0] yy [2];
  for (genvar k = 0; k < 2; k++) begin : g
    child u(.i(inc(a ^ b)), .o(yy[k]));
  end
  assign y = yy[0];
endmodule
