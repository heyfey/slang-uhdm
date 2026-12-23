interface ifc #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (input PT [1:0] din);
  PT [1:0] q;
  assign q = din;
endinterface
module dut (input logic [9:0] d, output logic [2:0] y);
  ifc i (.din(d));
  assign y = i.q[0].pay;
endmodule
