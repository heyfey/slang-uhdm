module dut (input logic [7:0] a, output logic [$bits(bit [0:7])-1:0] p, output logic [$bits(reg [1:0][2:0][1:0])-1:0] q);
  assign p = a;
  assign q = {a, a[3:0]};
endmodule
