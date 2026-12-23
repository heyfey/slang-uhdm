module child #(parameter int W = 1) (input logic [W-1:0] a, output logic [W-1:0] y); assign y = a; endmodule
module dut (input logic [3:0] a, output logic [3:0] y);
  child #(.W(2)) c1[2](.a(a), .y());
  assign y = a;
endmodule
