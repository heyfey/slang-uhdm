module dut #(parameter type bundle_t = struct packed { logic [7:0] hdr; logic [3:0] e; })
  (input logic [11:0] f, output logic o);
  bundle_t arr [2];
  assign arr[0] = f;
  assign o = arr[1].e[0];
endmodule
