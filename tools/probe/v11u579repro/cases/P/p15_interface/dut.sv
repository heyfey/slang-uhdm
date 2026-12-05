package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
interface ifc import pk::*; #(parameter cfg_t P = '{F: 16'hA5C3, T: 8'd5});
  logic [3:0] o;
  assign o = P.F[11:8];
endinterface
module dut (output logic [3:0] o);
  ifc u();
  assign o = u.o;
endmodule
