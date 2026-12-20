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

module mid #(parameter bit E = 1) (input logic [3:0] i, output logic b);
  if (E) begin : ge
    ram u(.i(i), .b(b));
  end else begin : gn
    assign b = 1'b0;
  end
endmodule

module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
