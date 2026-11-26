// rank 15 face B: scoped package typedef cast of a plain parameter (no system calls).
package pk;
  typedef logic [2:0] size_t;
endpackage
module child #(parameter int unsigned W = 32'd5) (output logic [2:0] o);
  localparam int unsigned S = pk::size_t'(W);
  assign o = S;
endmodule
module dut (output logic [2:0] o);
  child #(.W(6)) u (.o(o));
endmodule
