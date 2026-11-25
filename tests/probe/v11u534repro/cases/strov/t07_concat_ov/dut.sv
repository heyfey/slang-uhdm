module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.msg({"ab", "cd"})) u (.a(a), .y(y));
endmodule
