module dut (input logic [7:0] a, output logic [$size(logic [7:0])-1:0] p, output logic [$high(bit [3:0]):0] q);
  assign p = a;
  assign q = a[3:0];
endmodule
