typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
interface ifc #(parameter type PT = pkt_s);
  PT [1:0] q;
  assign q = '0;
endinterface
module dut (output logic [2:0] y);
  ifc i1 ();
  ifc i2 ();
  assign y = i1.q[0].pay ^ i2.q[1].pay;
endmodule
