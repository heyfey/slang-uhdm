// rank 15 face B (PatternFieldParamDefault): a module localparam cast to a SCOPED package typedef.
package pk;
  typedef logic [2:0] size_t;
endpackage
module child #(parameter int unsigned W = 32'd16) (output logic [2:0] o);
  localparam int unsigned S = pk::size_t'($unsigned($clog2(W/8)));
  assign o = S;
endmodule
module dut (output logic [2:0] o);
  child #(.W(64)) u (.o(o));
endmodule
