module child (input a, output y);
  parameter string msg = "none";
  assign y = a;
endmodule
module dut (input a, output y);
  child #("body ov") u (.a(a), .y(y));
endmodule
