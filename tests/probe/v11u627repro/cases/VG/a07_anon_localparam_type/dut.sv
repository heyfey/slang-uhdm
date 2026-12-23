module dut (output logic [2:0] y);
  localparam type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; };
  PT [1:0] p;
  PT s;
  assign p = '0;
  assign s = p[1];
  assign y = s.pay;
endmodule
