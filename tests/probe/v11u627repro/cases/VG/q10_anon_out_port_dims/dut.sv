module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output PT [1:0] o);
  assign o = '0;
endmodule
