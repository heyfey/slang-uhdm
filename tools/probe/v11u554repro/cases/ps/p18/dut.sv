// a select of a package parameter by an index that is a member of a struct signal
package tbl;
  parameter logic [3:0][7:0] LUT = {8'h11, 8'h22, 8'h33, 8'h44};
  typedef struct packed { logic [1:0] k; logic [1:0] m; } ix_t;
endpackage
module dut (input tbl::ix_t s, output logic [7:0] o);
  assign o = tbl::LUT[s.k];
endmodule
