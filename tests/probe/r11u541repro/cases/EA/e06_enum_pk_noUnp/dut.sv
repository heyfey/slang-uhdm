// rank 29 control: packed array of enum with NO unpacked dimension.
module dut (input logic [5:0] x, output logic [5:0] o);
  typedef enum logic [2:0] { A = 3'b011, B = 3'b100 } e_t;
  e_t [1:0] v;
  assign v = x;
  assign o = v;
endmodule
