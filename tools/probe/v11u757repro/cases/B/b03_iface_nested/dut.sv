package pk;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } mb_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage

interface ifc (input logic [3:0] i);
  import pk::*;
  mb_t q;
  logic b;
  assign q = mb_t'(i);
  assign b = tst(q);
endinterface
module mid (input logic [3:0] i, output logic b);
  ifc u(.i(i));
  assign b = u.b;
endmodule

module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
