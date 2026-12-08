module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  PT [1:0] p, q;
  assign p = '1;
  assign q = p;
  assign y = q[1].pay;
endmodule
