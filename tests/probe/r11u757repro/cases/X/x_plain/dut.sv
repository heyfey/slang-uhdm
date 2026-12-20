package pk;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } mb_t;
  typedef logic [3:0] v_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic [3:0] i, output logic b);
  mb_t q, d2;
  logic b0;
  assign q = mb_t'(i);
  logic [3:0] c;
  assign c = q;
  assign b = c[0];
endmodule
module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
