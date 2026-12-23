interface ifc;
  localparam S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
  logic [3:0] o;
  assign o = C;
endinterface
module dut (output logic [3:0] o);
  ifc i ();
  assign o = i.o;
endmodule
