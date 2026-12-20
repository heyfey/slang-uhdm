package pk;
  parameter int MW = 4;
  typedef enum logic [MW-1:0] { T = 4'h6, F = 4'h9 } mb_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage
module ram #(parameter int W = 32) (input logic [3:0] i, output logic b);
  import pk::mb_t;
  import pk::tst;
  import pk::F;
  mb_t q, d2;
  assign q = mb_t'(i);
  assign b = tst(q);
endmodule
module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
