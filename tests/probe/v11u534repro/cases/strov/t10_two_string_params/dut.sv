module child #(parameter string A = "aa", parameter string B = "bb", parameter int N = 1) (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.B("second"), .N(3)) u (.a(a), .y(y));
endmodule
