// rank 29: the element is a SCOPED package enum, parameter dims.
package p;
  typedef enum logic [2:0] { A = 3'b011, B = 3'b100 } e_t;
endpackage
module dut (input logic [5:0] x, output logic [11:0] o);
  localparam int N = 2;
  p::e_t [N-1:0] v [2];
  assign v[0] = x;
  assign v[1] = x;
  assign o = {v[1], v[0]};
endmodule
