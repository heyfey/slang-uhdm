interface ifc #(parameter type PT = logic [4:0]);
  PT [1:0] q;
  assign q = '0;
endinterface
module dut (output logic [2:0] y);
  ifc i ();
  assign y = i.q[0][2:0];
endmodule
