module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut #(parameter string M = "hello") (input a, output y);
  child #(.msg(M)) u (.a(a), .y(y));
endmodule
