module child #(parameter msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.msg("hello world")) u (.a(a), .y(y));
endmodule
