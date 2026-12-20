package pk;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } mb_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage
module ram #(parameter int W = 32) (input logic [3:0] i, output logic b);
  import pk::*;
  mb_t q;
  assign q = mb_t'(i);
  assign b = tst(q);
endmodule
module mid2 #(parameter int W = 32) (input logic [3:0] i, output logic b);
  ram u(.i(i), .b(b));
endmodule
module mid #(parameter int W = 32) (input logic [3:0] i, output logic b);
  mid2 u(.i(i), .b(b));
endmodule
module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
