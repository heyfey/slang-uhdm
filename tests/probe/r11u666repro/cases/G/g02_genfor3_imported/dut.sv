package pk;
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
endpackage
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y [3]);
  import pk::*;
  for (genvar k = 0; k < 3; k++) begin : g
    child u(.i(inc(a)), .o(y[k]));
  end
endmodule
