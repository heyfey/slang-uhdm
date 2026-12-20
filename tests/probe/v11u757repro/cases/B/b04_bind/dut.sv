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

module chk (input logic [3:0] i);
  import pk::*;
  logic c;
  assign c = tst(mb_t'(i));
endmodule
module mid (input logic [3:0] i, output logic b);
  ram u(.i(i), .b(b));
endmodule
bind ram chk u_chk(.i(i));

module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
