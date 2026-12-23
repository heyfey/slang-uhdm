module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (input logic clk, output logic [2:0] y);
  PT [1:0] arr;
  always_ff @(posedge clk) arr <= '0;
  assign y = arr[1].pay;
endmodule
