package pk;
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  function automatic logic [3:0] dec(input logic [3:0] v);
    return v - 1;
  endfunction
endpackage
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y, z);
  import pk::*;
  if (1) begin : g
    child u(.i(inc(a)), .o(y));
    child v(.i(dec(a)), .o(z));
  end
endmodule
