package pk;
  typedef struct packed { logic [7:0] W; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{W: 8'b1010_0000}) (output logic [3:0] o);
  assign o = P.W[7];
endmodule
