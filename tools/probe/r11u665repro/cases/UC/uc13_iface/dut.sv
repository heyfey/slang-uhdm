interface ifc;
  typedef union packed { logic [7:0] value; } u_t;
  logic [7:0] a;
  logic [63:0] o;
  assign o = u_t'(a);
endinterface
module dut (output logic [63:0] o);
  ifc i ();
  assign o = i.o;
endmodule
