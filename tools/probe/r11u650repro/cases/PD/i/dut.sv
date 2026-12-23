package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
interface ifc import pk::*; (input logic [7:0] r_i [C]);
endinterface
module dut (output logic [7:0] w);
  logic [7:0] x [2];
  ifc u (.r_i(x));
  assign w = x[0];
endmodule
