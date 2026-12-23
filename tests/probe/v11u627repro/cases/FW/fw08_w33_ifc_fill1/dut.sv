typedef struct packed { logic [31:0] lo; logic hi; } w33_s;
interface ifc #(parameter type PT = w33_s);
  PT [1:0] q;
  assign q = '1;
endinterface
module dut (output logic y);
  ifc i ();
  assign y = i.q[1].hi;
endmodule
