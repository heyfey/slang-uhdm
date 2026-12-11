package pk;
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
endpackage
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top import pk::*; (input logic [3:0] a, output logic [3:0] y);
  if (1) begin : g
    if (1) begin : h
      child u(.i(inc(a)), .o(y));
    end
  end
endmodule
