// rank 29 neighbour: the element is a VECTOR typedef (logic [2:0]).
module dut (input logic [5:0] x, output logic [11:0] o);
  typedef logic [2:0] w_t;
  w_t [1:0] v [2];
  assign v[0] = x;
  assign v[1] = x;
  assign o = {v[1], v[0]};
endmodule
