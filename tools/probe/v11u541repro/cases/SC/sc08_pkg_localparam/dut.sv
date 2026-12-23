package pk;
  typedef logic [2:0] size_t;
endpackage
package q;
  localparam int X = pk::size_t'(13);
endpackage
module dut (output logic [3:0] o);
  assign o = q::X;
endmodule
