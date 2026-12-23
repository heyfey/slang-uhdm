module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [5:0] y);
  PT [1:0] arr;
  localparam int W = $bits(arr);
  assign arr = '0;
  assign y = W[5:0];
endmodule
