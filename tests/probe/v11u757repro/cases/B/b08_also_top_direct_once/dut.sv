package pk;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } mb_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage

module ram (input logic [3:0] i, output logic b);
  import pk::*;
  mb_t q;
  assign q = mb_t'(i);
  assign b = tst(q);
endmodule

module mid (input logic [3:0] i, output logic b);
  ram u(.i(i), .b(b));
endmodule
module top (input logic [3:0] i, output logic o, output logic o2);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
  if (1) begin : g2
    ram u(.i(i), .b(o2));
  end
endmodule
