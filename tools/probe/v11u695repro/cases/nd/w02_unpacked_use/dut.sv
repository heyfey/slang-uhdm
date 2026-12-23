package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top (input logic [15:0] r, output logic [15:0] o);
  p::sh_t arr [2];
  assign arr[0] = r;
  assign arr[1] = ~r;
  assign o = arr[1];
endmodule
