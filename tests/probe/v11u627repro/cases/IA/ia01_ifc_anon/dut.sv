interface ifc #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; });
  PT [1:0] q;
endinterface
module dut (output logic [2:0] y);
  ifc i ();
  assign i.q = '0;
  assign y = i.q[0].pay;
endmodule
