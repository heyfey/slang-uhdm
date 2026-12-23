package pk;
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
endpackage
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module mid(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  if (1) begin : g
    child u(.i(inc(a)), .o(y));
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] y, y2);
  mid m1(.a(a), .y(y));
  if (1) begin : h
    mid m2(.a(a), .y(y2));
  end
endmodule
