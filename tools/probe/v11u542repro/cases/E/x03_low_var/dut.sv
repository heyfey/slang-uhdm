module dut (input logic [7:0] a, output logic [7:0] b);
  logic [7:2] v;
  logic [7:$low(v)] w;
  assign v = a[7:2];
  assign w = v;
  assign b = {w, 2'b00};
endmodule
