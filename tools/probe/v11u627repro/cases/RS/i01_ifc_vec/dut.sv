typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
interface ifc #(parameter type PT = pkt_s);
  logic [3:0] q;
  assign q = '0;
endinterface
module dut (output logic [2:0] y);
  ifc i ();
  assign y = i.q[2:0];
endmodule
