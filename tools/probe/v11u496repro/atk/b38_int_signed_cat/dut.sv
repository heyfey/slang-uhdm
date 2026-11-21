package p1;
  parameter int X = {8'hff, 8'h00};
endpackage
module dut (output int q);
  assign q = p1::X - 1;
endmodule
