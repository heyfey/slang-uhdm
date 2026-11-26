// rank 15 face B: a scoped package typedef cast in the TOP module's localparam (one view only).
package pk;
  typedef logic [2:0] size_t;
endpackage
module dut #(parameter int unsigned W = 32'd16) (output logic [2:0] o);
  localparam int unsigned S = pk::size_t'($unsigned($clog2(W/8)));
  assign o = S;
endmodule
