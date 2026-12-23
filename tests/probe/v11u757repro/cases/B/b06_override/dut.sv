package pk;
  typedef enum logic [3:0] { T = 4'h6, F = 4'h9 } mb_t;
  function automatic logic tst(mb_t val);
    return F != val;
  endfunction
endpackage

module ram #(parameter int W = 4) (input logic [3:0] i, output logic b);
  import pk::*;
  mb_t q;
  logic [W-1:0] z;
  assign z = '0;
  assign q = mb_t'(i);
  assign b = tst(q) ^ ^z;
endmodule
module mid (input logic [3:0] i, output logic b);
  ram #(.W(8)) u(.i(i), .b(b));
endmodule

module top (input logic [3:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .b(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
